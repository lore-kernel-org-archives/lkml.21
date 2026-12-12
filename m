Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071676;
	b=hy5gAlIrrkJFoW93nH4N7oLcv9+1ZpjA5BGoevLhWIMD+AuMwg7EFLi9M+BUkghX4Ceb
	 q83Kbng2dwRoAxABMA4kzlG0EX0ngOJK9fdEO1AS3w/31YokS2xx5K0Hq6mCVCz/efOzd
	 ISAAEahF1EEX++dTnsafWIQQS6/RJasgJ1FI8xqpoz3Zq71ols47hZ0STUJI+N7q3T3Bi
	 32zLg76u55jEBE7q4XbpkR6SfrxfgQ9VZ4mc9frB7eWU3Rs07kzg4rH811ClAkxBWHGSO
	 HiHlnKiEVTIHV8OZt1KEZ5c0xf4/47CkkaIu4gnHiFTczaFeJ+2zyKAXFOf8vxxmi3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071676;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=AmJ5XMzFstpVNtsbz6ScR4d4vVohDZS/WHSQnU2HyhQ=;
	b=DrwFni52GQyDPQk18jJZBPK13fuWTZ+Bxh4QeAxsnNlaPb1FXCZSAMkX0nvspCU2w390
	 x51MFhD86HSv3BKizwehjweF+IP4Vg66DUygs6vz4ZkFz8JjqZxgajRBt3dBuvq+fY2pJ
	 WBQKcgKqneko2ABv5jtSU9fzSrybD9HSgGlQg2RyEQXyBCVyyYZ26kS5Giq4NYtApCDaL
	 hF0adknqogT8EESQow0UGyvY6GTIilBA/xjPLig7OIRrMMEnlD8XR3ZFo259Ttem6OXZA
	 0/8GFDR9u419di2UVi1eRV3qCl06BrNo9+15Mrxl8sJ7KwLd7fgeLoPc9LO+iI8hLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=G6DvunWi;
	arc=none smtp.remote-ip=57.103.68.73
Received: from outbound.mr.icloud.com (mr-2001c-snip4-11.eps.apple.com [57.103.68.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15E3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=G6DvunWi
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPS id 219B31800151;
	Sat, 12 Dec 2026 10:34:33 +0000 (UTC)
X-ICL-RepId: 01a269d1-9ac2-7597-a73e-a6c0a3842f38
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797071675; x=1828607675; bh=AmJ5XMzFstpVNtsbz6ScR4d4vVohDZS/WHSQnU2HyhQ=; h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:x-icloud-hme; b=G6DvunWih1viqH0Q3LDtpBRE6OigtPZ7yqq620znlrTBP4wGNJ72W//dyb579F5S8jj+sQvIc2eI6g1gXt+QvaXpZS5y617Otj2TuEGnhbWC5Hh6UeaeF6xiZWNQIBtVNL2+D7fVbQDz/Lq+aRcWoVxvY+i8N7zNA/D8xjnVix/G/+sLnl1a7B3fNXSooRx4DS4hNzRB7yGgH8riRW0R4wZkO1CMwCWcs9t6/dj70w3gKVze6z6sOLWVQ5QgtKb156zpZFFmFV//aJV//7v+yKqraRZYlw0y6sF+girP5kP/Bo7hiPVP7ssSdMT+oigp8zhpxFjBQ8z29mRPKssq3Q==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPSA id 17CC91800205;
	Sat, 12 Dec 2026 10:34:31 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Subject: [PATCH 0/4] drm/radeon and amdgpu: fix CPU accesses to VRAM on
 arm64
Date: Sat, 12 Dec 2026 21:34:27 +1100
Message-Id: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasilicon.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WNQQrCMBBFr1KydrAJtohXERfTZNpENCkzbamU3
 t1Ewb3L9/m8tykhDiTqUm2KaQkSUsygD5WyHuNAEFxmZWrTaqMNjDhZ7ziN4PgJjI5ShFnyDxK
 gtSSSWKBPDJMnWCzB8GhOLzgTamx1WzfYqKwfmfqwftLX25dl7u5kp9Irjw6ztmOM1pfpVz7+W
 S4ete9v10JaduwAAAA=
X-Change-ID: 20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-8ea1a61605a5
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Marek_Ol=C5=A1=C3=A1k?= <maraeo@gmail.com>, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX0rzPL8vWt3cY
 N8xsllCISwb0OJGAU/CFysjVI9akihuwAmoEy0rfO+z21Iv1I0xrZ5Y9fz5oyseeTpVMDE5fpMH
 J6pjBmcNzJ1EbVr8+F1KZPKen4Z/9WYCmAZG8VdwpLrYq8DGHoyizlMjZLfDRl+9V+WC/mBy8V5
 rzKRfnaDytDtuk7QXwxoBNeVKBHNXv0kC3veOdkQtUPwnuTTmDjq41LL2x5FgLtM2KbnxNpSTeT
 zxXlMMCJYDu70wTcnX/5Art4iGLbFDtdKr/0yduhTth46uj+ZOIPVRTUJBAbHALHt3o0HeZc712
 WNF8QeSzSKuCzblxjsYwLAgn/3yan4Xm14jKAVjA86pvYndxuB4QbSeAI7kwwk=
X-Proofpoint-GUID: d6jFuYc5zelddBa0W6xhdemc0gt0Xvjh
X-Authority-Info-Out: v=2.4 cv=NddzRGD4 c=1 sm=1 tr=0 ts=6b1d233a
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=sDovXfaXSf7fhjjRrxC9:22
 a=CKCxWeCRAAAA:8 a=Odd-irbtAFhHJkxYSJwA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-ORIG-GUID: d6jFuYc5zelddBa0W6xhdemc0gt0Xvjh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX1NXY25VHHPcs
 4ZW5ATesyGNfjjfPlqV/LY0xsa8c08AhygE13VmJ08G1CwXrXvmHWDoAIiljQhqIV24fpBkmYEf
 c1o5qdWgbzNnEHZ6rIiQHqi4Hksk+Ws=
X-JNJ: AAAAAAABFVwV4IQAOvIyRk4ZfGX2o0NC/dZYdvGPextRbXwcO87wWlS0DukGG+VBN6VvDs
 II4Xivxj3KSshaPQsKFhfkSvZXOwMmL/qTSj5jPhc4p9DHqk9o2fMyTD+13dLm/gtKmKQi
 f91CLLyE6T5R6nZ9vdOF0qOwnXX19l95VP3mqPNTnZl/YU/0cqGWJhZaRUrxDfxw0gMnwx
 DSp3ToULa2q6pOOWYNaJPjxPWWrN/bxA8fx1JV76sMZ+05MdZYJ3Yd4zj1Qm88qCRqAo5I
 xCSD7Cgu0cJGVh1ffrH5ev/AtCmeZXC2HQbqXvZAsqbLlWLuijAzRSD2djam+gcw2YtP4O
 5lu64GOJ2mj60CnREoLtc2Jzl19FOYYfz2p/4CipWpy4yFa76/stwrOVprnG2P68Kpg5Jh
 m2L8iZYouG7IgiiSYrnOhSwPqzHc9UmZnu3Yr63hdcDDzPYLrQbvdH9YhrGvUpeDXIPXzr
 LzsqzsrJYe6xyUzgtQUVVSvsI9I4wnccAFXhx6XfiOEFcokY8YYG1Txp0TJV4H9OYSQemB
 nijcFyWXGDZVpD12vkCSNXOXd/OV1nITkRohdwM62scEtpKQz3yOXQ26aLZQCIihJ+xRXj
 DLdD7j9lvU769xvLhxhegWDKZ48H0S24Wg2XkoQc0tRducwGgkAls9cW5Jj83r38jqq3dQ
 5TUhCsJRG6crTiZrd75Fc1cLiX+vRC1V2KBMo5/DqotjhhUg80E3iWb/Vm92I4dNkbLiJN
 gY5dnCqRs7Zu+4meUn3Oeo834lNT3w5ocvTIYF03p7qumVcEgviTNwdTrKB2Zl9uy0ZyvP
 UsOpn/Fw8G7calyvzbwhzLg+fj9xLF2Y3PIKZ8/pTQtt6QVcz86cNyeyqVb5map7BfoONP
 7moSsIpa72kyLPALYcdZhWoBxZ938ZLx1gn/6uMCXjEtXPRO62rm4o4LKVmfGEyy2HjtLT
 eidT4xYFwTlN2oT/SA7SoqobdoQHrsBAdGJ2RhQSzE8qkVioIqkEdQNACmmPdcug+3HXqr
 UiywIDaT2fIQ/hRh2fYoyyTJfH1R9cJ96pZ+ETVOdCuqDvH7Zx2GvE9k0IY5zV6Dl1KMer
 tn3Y4jrbXs2F2irQnHN/QAYpSuSsQg1ZeR2GpMJfQr3aVzDAdqJ/x/KcJ9IhzxpO8MwQRy
 gWZjiDYUg5sj4gdb4rYz/C12ADfMeTHMbkj2USVkmT5RgAvnReVYhPFmBkrzYtWiXgpBGz
 yjSGypoOjiIK3F6E4DRNXllY09FSq2LEgNd0i5xwAhbx44dEcAND9IHkUBxgrxNOJ3XnCY
 2SHqr9Q480YwlFIrTtFSgc0SB+XHk4Jw8b431N+whF04Rf4PgseY0Uz+PHS/9mIrjid9c3
 7dMbe5Mk43hmRnMeckzsexvQScuGxLexpzF6XD2R6/IacTs=

The problem

radeon and amdgpu write to a few buffers in VRAM with plain memset(),
memcpy() and pointer stores. Those buffers are reached through the
PCI BAR, so they are I/O memory. x86 generally tolerates this. arm64
does not: memset() may zero memory with DC ZVA, and the compiler may
merge stores into wide or unaligned accesses. Neither is allowed on
a Device mapping, and DC ZVA also failed on a write-combined BAR
mapping.

We hit this with a Hawaii R9 390X (1002:67b0) in a Thunderbolt 5
enclosure attached to an arm64 host (14-inch MacBook Pro, M5 Pro,
K114s) running a downstream 7.3.0 kernel:

 - radeon panicked with an asynchronous SError while clearing the
   VCE firmware buffer.
 - amdgpu took an alignment fault (DC ZVA) clearing the GFX7 HPD
   EOP buffer, and, once that was fixed, another alignment fault
   on an eight-byte store at offset 12 while building a UVD message.

The approach

Switch these accesses to the I/O helpers (memset_io(), memcpy_toio(),
memcpy_fromio(), writel()). Patches 2 to 4 do this only when the
buffer's live mapping is I/O memory, and keep memset()/memcpy() for
buffers in system RAM. The bytes written, their offsets and the
buffer sizes are unchanged.

 1. radeon: upload the VCE firmware (including the VCE 1.0
    signature block used by SI) with I/O helpers. This BO is always
    pinned in VRAM, so no check is needed. Stands alone.
 2. amdgpu: clear the GFX7 HPD EOP buffer with memset_io() when its
    kmap is I/O memory. Adds a small helper,
    amdgpu_bo_kmap_is_iomem(), that asks TTM whether the live
    mapping is I/O.
 3. amdgpu: build the UVD create/destroy message headers in RAM and
    copy them into the BO with the right helper.
 4. amdgpu: read the GART reset marker with memcpy_fromio() when
    the GART table is in VRAM. This one was found by reading the
    code, not from a crash.

Patches 3 and 4 use the helper from patch 2.

On x86 the generated instructions for these accesses can change,
but the data written, the allocations and the reset decisions are
the same. No map, unmap or free operation is added.

Tool use

LLM coding assistants helped port the fixes to amd-staging-drm-next,
assist commit messages, and review the series. I have reviewed the changes.

Testing:
Hardware (downstream 7.3.0 kernel, M5 Pro host, R9 390X over
Thunderbolt 5): with the downstream versions of these fixes, radeon
passed all eight ring and eight IB tests and rendered with radeonsi.
With amdgpu, UVD and VCE initialized, no further IB test error was
logged, the card rendered with radeonsi and enumerated in RADV.

Not tested on hardware:
 - This port to amd-staging-drm-next itself. Upstream does not yet
   support the M5 Pro host, so it could not be booted.
 - The SI VCE 1.0 upload path in patch 1 (Hawaii uses the other
   loader).
 - The GART reset path in patch 4. No reset was reproduced.
 - Any x86 GCN system.

Build checks: the affected objects were built with GCC and W=1 for
arm64 and x86_64 after each patch. Sparse and Smatch reported no
new diagnostics.

To reproduce on a similar setup, build both drivers as modules with
CONFIG_DRM_AMDGPU_CIK=y, keep them from loading at boot, capture
output over netconsole, then on separate boots load one driver:

    modprobe radeon cik_support=1
    modprobe amdgpu cik_support=1

and compare probe and ring/IB results before and after the series.

---
Ryan Murray (4):
      drm/radeon: use I/O accessors for the VCE firmware upload
      drm/amdgpu: clear the GFX7 HPD EOP buffer with I/O accessors
      drm/amdgpu: use I/O accessors for UVD messages in VRAM
      drm/amdgpu: use I/O reads for the GART reset marker in VRAM

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 32 ++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.h |  8 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c    | 62 +++++++++++++++---------------
 drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c      |  6 ++-
 drivers/gpu/drm/radeon/radeon_asic.h       |  2 +-
 drivers/gpu/drm/radeon/radeon_vce.c        |  8 ++--
 drivers/gpu/drm/radeon/vce_v1_0.c          | 50 ++++++++++++------------
 7 files changed, 94 insertions(+), 74 deletions(-)
---
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
change-id: 20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-8ea1a61605a5

Best regards,
--  
Ryan Murray <ryan@aurorasilicon.org>

