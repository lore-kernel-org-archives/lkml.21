Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635924;
	b=rSK3YaiDYB7cBV75qVTHNTCNZzxOpmn0vHOY5wiYJghulKsDIkVsuBBHP4IJkSTRluZS
	 xM3e3kpHp4PCG6xU1NgdN7ry7zO16jpyIKceTpy6qU8+yAu4ANJ+H7pzxxVC0e5ZwXnk4
	 w/ZHgPHEr/VVyF9R7bbuWhiQhQScRlhI75O7rh6cbumUKpmfMHaUJCWpY9vC34Q64RCck
	 BRZZzagbKzyMGysKda8HczgahfEm2vJnxXR+pvszFCwXRUjdsH/CiDAN7HIof9rSXxPDy
	 5VzqFhC1+uGWUMFUZyNfjfXR4rZJu7A/k6mfm3UBXhuVl5zs4qXEBNY52hgfQ6eX9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mo7EXxhHtRGU7hboRGcmo1jlGLTZpiLBdFITbQPok+g=;
	b=O643Z83WoviLMn642N6QPsTrJ5RYYtml+CzetZUEoNqQdtHukvWrFXhucqIe4a+Y+jU5
	 n3jOyuSur/fcGBSMJgzSSCg8kUJFUeRG23cjbQDKWIHXVKc8Kl+rA7gSpvgDHEZj8PSa3
	 XX0BTp4jqOgWXklZ+r8oz/J6w3JMSgSqxJFTtiL0DNHHPeCLhya1xyI5Tv8ZoASJUmX/v
	 pnzoJY3V7Xdmi1ivsSvQ+GmADRRlL9wqtiGbA/Su3cKb9f1HYLvpAy94zVI9nEfc+AqXV
	 NznfJep+NiR2nMYgjkt91IIM/8+vp+q2vXLfSeMwUUnYBV5BrlASOrcqawDjR7t/SbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlelv0U9;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8749F606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8749F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlelv0U9
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1dd7bf43so1068677a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635923; x=1799240723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mo7EXxhHtRGU7hboRGcmo1jlGLTZpiLBdFITbQPok+g=;
        b=xlelv0U9bzAx9y3JnzwTZgcPfaQX9QY+zcJhZ1hT2ZA5cOJE0cDUKLnkU210TI5dQz
         YS2zbY4qQqVL7/suddDNJRRFEAzp3CqmFLfdslGg8e70H/XvMDBqHTYy9rfm5NNYsblJ
         cFbY/8BLN6K6Rk1iBg0jpCGep4wnDJDLmt3oqSr/swyab4Z3T3YbJHxV9QziaSbG/jF0
         p2+/El/3V6S5lezwqQlXCUa+pxS1+BNPi8RJU9dxbnOL4sCbvxhV0e4cYvkMWGQmvXiY
         K2KjeO1abrwRGwE0bR+f7HXivc95hoQvUvkkrbmhEQF+p+nHsFrJHWBUvyXPpdbK76Az
         INng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635923; x=1799240723;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mo7EXxhHtRGU7hboRGcmo1jlGLTZpiLBdFITbQPok+g=;
        b=vMK1iX46C8ojb10zFlgo3MINcjhfy3JBCfGNELMyvV49/1mLQr6zRgejtvEZqgdPoa
         v5VsPQ7Y+Q9wkw2tM/wDcuaXNB2Xay4LBx8aIMLL2b1PCJbjqVXjQU1aMT/YZ8LA147Z
         kRm3ZK+JMIVLD1y5B7R+6+2FWJzo5dQr1lTruvej2qedLGliCBaGr+6WYB5h0x7uVBDX
         yKoCK9ywlIixKP2RMSzpo8b1F82tNK65Q/lLDrkAs+gVRvwg6D28I1EfdX8NR6Ne6ZQq
         sO1rgMyIk807CcoHx+Z7Mb+ME9RJnrQZ0Z9uOwDYjNI282W2y6358+k44A2/uiDqG1Va
         tDiQ==
X-Forwarded-Encrypted: i=1; AL+hErG1LXtnd9n9jazeJKQwaTOUWA+/5e2Lz/fiCjn8dil4JAR/7eaXZ0692aWDq90VJTBQwm8lE8dY6hzHIX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/jmdBeZTeWe4L+YYbXI7/FU7ZEbWwFiGZBMVjwxWzfwgheGP5
	XTrEvxJruwKyrAeObrZe3nO0eE6Dz0YhcAB3EVK0mcKeHu6CU2Xn3hyfpycwVjE7+iLiJpNBXgc
	=
X-Gm-Gg: AZFdTZejLrw/F8Ui7Ubc0aeCznm+oXuPBS0+6j/YwIYUZiX7lywJp39jdwPEAwTruPa
	3dvjuvoD6kqId5D8OQ6X2J7bOb74sl/ZtCQugujCIFrZuAxRLyVRSWZoP1CIIt4L/HXgTuVD8RX
	7NjtLnVxeLDaHgNJYxvDNi6FSflY4jmfT+HQfTeK5rBAZ/oT6tOvuZ8qWT1T21+uj/d5BqY7/cl
	3sMB7cgm7GYtoHLIQ6szZUTkEc621lQ5b1kZfS5DPmEnl93vP92Qld6dJJNXt8ZyiB3eAYLipkr
	pSF5rYhlkd8fZw5WZ1CgK4rhai9L7L6IkhD0EbBGzmo0DOawYUdrU8zdla57cK8ZoWb859qytZZ
	aT/hFcUS33h/Sn8/r75opgEF4VYUulOTIGT+XTQC4e+Seuf1YYN3i+ATnLcy4JLfBiGZL7D417D
	2jBLXKycG0g/0uq4nL5tTjBxms9z7c3SSk1dZIr/d5tdwhnN/qw71nyUh/PxuJGAjIZ7MBmguHm
	/VXrqkhShgb6ro6IDY0eqv4FJzzXZZ8wlyarKaKTEQVrBDBKLThrLtRrYrRDv9SNB2xxVNMWf4N
	vxc/Xda5KhLGu3FglPDjjiQHYJZ4ILODp+cPAl5zC2oKS+NU14GOs7NjYIO2MLHN3bB/AvSshv0
	cANOS
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id 98e67ed59e1d1-3bc99b08a99mr6675446a91.25.1798635922687;
        Wed, 30 Dec 2026 05:05:22 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm60131826a91.0.2026.12.30.05.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:05:22 -0800 (PST)
From: l1za0.sec@gmail.com
To: alexander.deucher@amd.com
Cc: christian.koenig@amd.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	timur.kristof@gmail.com,
	pierre-eric.pelloux-prayer@amd.com,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH] drm/amdgpu: subtract the VCE1 firmware signature size
Date: Wed, 30 Dec 2026 21:05:08 +0800
Message-Id: <20261230130508.4137844-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

vce_v1_0_load_fw() copies the microcode payload with

	ucode_size = hdr->ucode_size_bytes - sizeof(struct vce_v1_0_fw_signature *);

which subtracts the size of a pointer instead of the size of the
signature object. On 64-bit that makes the copy 324 bytes longer than
the microcode payload, so it reads past the end of the firmware buffer.

Subtract sizeof(*sign), decode the little-endian length, and reject
lengths shorter than the signature before subtracting.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 3e5a1d5bb2ff ("drm/amdgpu/vce1: Fix VCE 1 firmware size and offsets")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
Testing:
Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64 guest
(-machine q35, 512 MiB, one vCPU, no disk or network device) with
CONFIG_DRM_AMDGPU=y and CONFIG_DRM_AMDGPU_SI=y.

The guest has no AMD GPU, and the VCE1 path is normally reached during
amdgpu probe on Southern Islands hardware. A restricted test-only harness
therefore fabricates the minimum amdgpu_device/vce state, resolves the
unmodified static vce_v1_0_load_fw() through a temporary kprobe on its
symbol, and calls it directly. It does not exercise a real PCI probe or
a VCE engine; this is a software-harness test of the firmware-size
arithmetic in the target function, not a test on AMD hardware.

The synthetic firmware is a 12288-byte vmalloc buffer placed so that its
end is at a page boundary. It has a 4096-byte header area, a
ucode_size_bytes value of 8192, and a 332-byte signature at offset 4096.
CHIP_TAHITI is selected and the signature table contains one matching
entry.

Before the patch, ucode_size is 8192 - 8 = 8184, while the source
&sign[1] starts at offset 4428. The copy therefore reaches the unmapped
guard page at offset 12288 and causes a native page fault Oops in
memcpy_toio (RIP: memcpy_toio+0x35/0x50) called from
vce_v1_0_load_fw+0x10f/0x150. The fault address equals the end of the
vmalloc buffer, the source pointer RSI equals that address, and RDX is
0x1ff8 (8184). In five fresh boots this happened 5/5 times.

With this patch applied, the same frozen initramfs, firmware buffer and
call path return 0 and set keyselect to the signature value in ten fresh
boots, with no page fault, Oops or panic (0/10). Summary: before 5/5
page faults; after 0/10.

On this x86_64 configuration memcpy_toio() uses string instructions, so
KASAN does not instrument this source read. The observed symptom is the
native guard-page page fault, not a KASAN report. The buffer is aligned
at a page boundary to make the overread observable; a firmware buffer
not placed there can read into adjacent memory without faulting.

 drivers/gpu/drm/amd/amdgpu/vce_v1_0.c | 7 +++++--
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
--- a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
@@ -201,7 +201,10 @@
 
 	hdr = (const struct common_firmware_header *)adev->vce.fw->data;
 	ucode_offset = le32_to_cpu(hdr->ucode_array_offset_bytes);
-	ucode_size = hdr->ucode_size_bytes - sizeof(struct vce_v1_0_fw_signature *);
+	ucode_size = le32_to_cpu(hdr->ucode_size_bytes);
+	if (ucode_size < sizeof(*sign))
+		return -EINVAL;
+	ucode_size -= sizeof(*sign);
 	cpu_addr = adev->vce.cpu_addr;
 
 	sign = (void *)adev->vce.fw->data + ucode_offset;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.51.0


===== vce1_fw_probe.c =====

#include <linux/err.h>
#include <linux/firmware.h>
#include <linux/io.h>
#include <linux/kernel.h>
#include <linux/kprobes.h>
#include <linux/module.h>
#include <linux/slab.h>
#include <linux/string.h>
#include <linux/vmalloc.h>

#include "amdgpu.h"
#include "amdgpu_vce.h"

#define VCE1_TEST_PAGE_SIZE 4096U
#define VCE1_TEST_FW_LEN (3U * VCE1_TEST_PAGE_SIZE)
#define VCE1_TEST_UCODE_OFFSET VCE1_TEST_PAGE_SIZE
#define VCE1_TEST_UCODE_BYTES (2U * VCE1_TEST_PAGE_SIZE)
#define VCE1_TEST_SIGNATURE_SIZE 332U
#define VCE1_TEST_SIGN_LENGTH 256U
#define VCE1_TEST_BO_SIZE (1024U * 1024U)

struct vce1_test_fw_signature {
	int32_t offset;
	uint32_t length;
	int32_t number;
	struct {
		uint32_t chip_id;
		uint32_t keyselect;
		uint32_t nonce[4];
		uint32_t sigval[4];
	} val[8];
};

_Static_assert(sizeof(struct vce1_test_fw_signature) ==
	       VCE1_TEST_SIGNATURE_SIZE,
	       "unexpected VCE1 firmware signature size");

static struct amdgpu_device *test_adev;
static struct firmware *test_fw;
static struct amdgpu_bo *test_bo;
static void *test_vcpu;

static int __init vce1_fw_probe_init(void)
{
	struct kprobe kp = {
		.symbol_name = "vce_v1_0_load_fw",
	};
	struct common_firmware_header *hdr;
	struct vce1_test_fw_signature *sign;
	struct device *dev;
	u8 *fw_data;
	typedef int (*load_fw_fn)(struct amdgpu_device *adev);
	load_fw_fn load_fw;
	int ret;

	test_adev = kzalloc(sizeof(*test_adev), GFP_KERNEL);
	test_fw = kzalloc(sizeof(*test_fw), GFP_KERNEL);
	test_bo = kzalloc(sizeof(*test_bo), GFP_KERNEL);
	test_vcpu = kzalloc(VCE1_TEST_BO_SIZE, GFP_KERNEL);
	if (!test_adev || !test_fw || !test_bo || !test_vcpu)
		return -ENOMEM;

	test_fw->size = VCE1_TEST_FW_LEN;
	fw_data = vmalloc(VCE1_TEST_FW_LEN);
	if (!fw_data)
		return -ENOMEM;
	test_fw->data = fw_data;
	memset(fw_data, 0, VCE1_TEST_FW_LEN);

	hdr = (struct common_firmware_header *)test_fw->data;
	hdr->size_bytes = VCE1_TEST_FW_LEN;
	hdr->header_size_bytes = sizeof(*hdr);
	hdr->ucode_size_bytes = VCE1_TEST_UCODE_BYTES;
	hdr->ucode_array_offset_bytes = VCE1_TEST_UCODE_OFFSET;

	sign = (struct vce1_test_fw_signature *)
		(test_fw->data + VCE1_TEST_UCODE_OFFSET);
	sign->offset = 0;
	sign->length = VCE1_TEST_SIGN_LENGTH;
	sign->number = 1;
	sign->val[0].chip_id = 0x01000014; /* CHIP_TAHITI */
	sign->val[0].keyselect = 0x5a5a1234;
	sign->val[0].nonce[0] = 0x11111111;
	sign->val[0].nonce[1] = 0x22222222;
	sign->val[0].nonce[2] = 0x33333333;
	sign->val[0].nonce[3] = 0x44444444;
	sign->val[0].sigval[0] = 0x55555555;
	sign->val[0].sigval[1] = 0x66666666;
	sign->val[0].sigval[2] = 0x77777777;
	sign->val[0].sigval[3] = 0x88888888;

	dev = root_device_register("vce1-fw-probe");
	if (IS_ERR(dev))
		return PTR_ERR(dev);

	test_adev->dev = dev;
	test_adev->asic_type = CHIP_TAHITI;
	test_adev->vce.fw = test_fw;
	test_adev->vce.cpu_addr = test_vcpu;
	test_adev->vce.vcpu_bo = test_bo;
	test_bo->tbo.base.size = VCE1_TEST_BO_SIZE;

	ret = register_kprobe(&kp);
	if (ret) {
		pr_err("VCE_FW_PROBE_KPROBE_FAIL rc=%d\n", ret);
		return ret;
	}
	load_fw = (load_fw_fn)kp.addr;
	unregister_kprobe(&kp);

	pr_err("VCE_FW_PROBE_BEGIN fw_len=%u ucode_offset=%u ucode_bytes=%u signature_size=%u\n",
	       VCE1_TEST_FW_LEN, VCE1_TEST_UCODE_OFFSET,
	       VCE1_TEST_UCODE_BYTES, (unsigned)VCE1_TEST_SIGNATURE_SIZE);
	pr_err("VCE_FW_PROBE_INPUT buggy_len=%u fixed_len=%u vmalloc_start=%px vmalloc_end=%px\n",
	       VCE1_TEST_UCODE_BYTES - 8U,
	       VCE1_TEST_UCODE_BYTES - VCE1_TEST_SIGNATURE_SIZE,
	       fw_data, fw_data + VCE1_TEST_FW_LEN);

	ret = load_fw(test_adev);
	pr_err("VCE_FW_PROBE_RET rc=%d keyselect=0x%x\n",
	       ret, test_adev->vce.keyselect);
	return 0;
}

static void __exit vce1_fw_probe_exit(void)
{
	if (test_vcpu)
		kfree(test_vcpu);
	if (test_bo)
		kfree(test_bo);
	if (test_fw) {
		vfree((void *)test_fw->data);
		kfree(test_fw);
	}
	if (test_adev) {
		if (test_adev->dev)
			root_device_unregister(test_adev->dev);
		kfree(test_adev);
	}
}

module_init(vce1_fw_probe_init);
module_exit(vce1_fw_probe_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Restricted VCE1 firmware load probe");

===== init.c =====

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <unistd.h>

#ifndef SYS_finit_module
#define SYS_finit_module 313
#endif

static void say(const char *format, ...)
{
	char buffer[4096];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length <= 0)
		return;
	if ((size_t)length >= sizeof(buffer))
		length = (int)sizeof(buffer) - 1;
	(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void power_off(void)
{
	fflush(stdout);
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

int main(void)
{
	int fd;
	int rc;
	int saved;

	say("VCE1_RUNNER_BEGIN\n");
	fd = open("/vce1_fw_probe.ko", O_RDONLY | O_CLOEXEC);
	if (fd < 0) {
		say("VCE1_RUNNER_OPEN_FAILED errno=%d\n", errno);
		power_off();
	}
	errno = 0;
	rc = (int)syscall(SYS_finit_module, fd, "", 0);
	saved = errno;
	close(fd);
	say("VCE1_RUNNER_MODULE_LOAD rc=%d errno=%d\n", rc,
	    rc < 0 ? saved : 0);
	sleep(1);
	say("VCE1_RUNNER_END\n");
	power_off();
	return 0;
}
