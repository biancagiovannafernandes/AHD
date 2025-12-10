# 2025-12-10T09:13:29.867605500
import vitis

client = vitis.create_client()
client.set_workspace(path="H:/AHD_convolution")

comp = client.create_hls_component(name = "convolution",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="convolution")
status = comp.remove_cfg_files(cfg_files=["hls_config.cfg"])

status = comp.add_cfg_files(cfg_files=["hls_config.cfg"])

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

vitis.dispose()

