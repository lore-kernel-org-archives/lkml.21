Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545736;
	b=RwKf/Rlc4OdqQXA6ug8hlS6VnVt4HA/8m4cFv77HFsviKxhnU+rysmOj9OIj9W+zJDzp
	 oMfvElGBFv9vIzw/TJ/3b0Uf+iX+AK8wHCK0YzjsiBMXxYLlkXYwTVTF1FxBBI3YUTVtR
	 ehLKEXl1TAldZrZrDR/4omSogmSbtkDn7oUl+yydDKi88XR0QFsuQGOiMTeKtn7L/is8n
	 2OjIyPr2mKpbmf3efxa6e23UZQPrT07FV+AThrgIWiysXWlIa3RxE8Pr/N0+stk3kqI1s
	 +XdP/EjOUKE3ZoWZtKewWHX+YViJJf5Qlqkoh6iWAY4nU1yTmQKS3HFSX69IBxsG2IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
	b=fWMOoo0B0u3dD5MR32SDH51HrpfLjV5YNXoMYXtzuvylYWjM0Z0LvlCoBFupgbDO8/Ay
	 YtKYWYc9PjGo13zsDcw+8JJkbIgin/tKXWgWjBabM8QUVgS3DGwiIAppTnggdIinl5a4T
	 +RiQpTuVSAfcZ+z6zjvgIAMsNRRfizLOHYm1JNXHtgGbCT0QwqCaStWOC1HCDUkIMZc4s
	 mRknIYW0reDNLpFt/LXjAHNmdylD/Kl7wToOi/53YtagavN/EdR8JuHh3LMlTDClLrLhq
	 M2KHOfSFPQgoTgUxNT6JyO8JEjleVbDKuFRPLVu0g4yjbp+iDaUVVdR02ZEsww5VaRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKt1mNmP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B49C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B49C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKt1mNmP
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso597652b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545735; cv=none;
        d=google.com; s=arc-20260327;
        b=rYbK7tCUhqnsCkJ3wxbvgTlqXq1jz4JtK01LPv6RxOvOLWHQb9/I9q8/Ycu4kz6B1x
         nr2qXwLqI2igHV/fo1lgNDFZ2LWTYRx041lllxZKBFf7Dx2dCtS7dI4PyYrgFPbTlri4
         VLQzjFZyXkH0IwHEA/1FC2BiG851wUjnwYzOYRkP5gwZy/BVB96EqM+AtTNaFZs9ENOm
         8Itr1asNyPNC2ptGj5f/gfpxYZYgmiAdSnUAq8W3+1gzVPsiSIY6B0fEUf64Yti87HkN
         M4u81qlMZDwL49OPOvhsVww4dIB5ACOrhF1Wjo1DhK57VSC10gwlXHWy2mJjacYXZx3y
         1eYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
        fh=Mj8aSEvR6nCKQRPRrJ9GoGzSBD9gvJQB7wewK4KLOt4=;
        b=OnmPGWWurUg8IFE/210EDh0PwM8X3JUx6cufSbHRevXXtco5OhCmccH3ION7ycaq1l
         +p9MPeGrQRW+1RvHxxUCBhJegOJtzUReD6sIeDpINdLJ6GaP2ccWQlT1ar9VzHMjqHEj
         RjME1Q885K3mFMiMHLkhDz4l0j2JSZPUY1mpDUuZYaGYyfF80VW3cB9AQBchkeuL/pxu
         MUXTaGIdUW4zAxYNwJ3wj/YisvzPRMEa7hqVOEiK2WpsRciNTfd3DfHqKGAEjkMgeWur
         5mjf1ValcIE1+C0J82XZtzYXYFnOEdB6TphBy1XX9CQZ+nTHKDlw99E3ferv0sM7Ifd6
         FXmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545735; x=1798150535; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
        b=mKt1mNmPsEbEMz/ykMXhRjhFDgHWKDHPJ0bhoCDpzm7mqkdmcmEjpY0TEI2tKY6Mlp
         Y9umXEFcAeuLxCsU82biMwN21BbDKkMhF5g6278Il9FM1+9oP8+tQ4UvEd5gZK6g+ViX
         9rHkrrafQuZIOFt67nF7pmjCRffyYvwq4C/jSXBRpS6NFdiy0O4ydDUtAenVL4SeU2F0
         eEhQ8DIFD3TcfhQscmYY0bKNZ8BT5BG3T7mtdTFpZCl7RNvJs8UWEaqf1IYBcvqT7keB
         dhd0QR+EgDK52ktTrN/9UTE+CkvU1Y3R+CEl3lNH5Svg9VdyJfySSNWqTdAgOwVfYZaL
         hsdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545735; x=1798150535;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
        b=mVsgbcO3cDgbv0/GlDXrUQytrRocHqgWVu7/0xDdkUDqRCPIAdZ3OKd8ZiFIqYucaY
         vRYjTqGwI3oN36AUlvMD1Ub44fbe5q7WEqQifHkaYk8P4z14pGxE+UeWrNFqxvOJMP2f
         z1hNlT03gTo8m81C6EErwzvtWNrg/wBMUXmmqV0qnINEcLm48v2cWnJkIv3Ll6kaOyJz
         HRN8AjJOxDp8QdcITrIFD3C2CPMZNmS05QLwOsgdLAwijb0DoUk14e/XwkDcAMzOgaUd
         Es0gD8VWlFm839GPThnU8DRmLZudpX+u7Lwjgj894kIg4rOAo8PEU5yNU9DQtQ2l88Vw
         zUjA==
X-Forwarded-Encrypted: i=1; AL+hErEoekYwyI1ztKgDoemRTWBQGqrB+5JSXaVBy0vuBCSjF5lKCoKKFZrPhqqvDo2neHEMX9S8xBFD4x8QVpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9IXSzXgPzwLogTKTb3aEXYfZQWrgaOSeDreBCHAzx7+p69Mxf
	lVx34LkW1dH+4x4Ysj2/TVrrvHknQF12npzAA3lD1HxKMqtWxGArQAGwzLptfqSUv0f68q1YwhC
	3VHG1U6YHFnZ4IVj5JXC7g94fJuqQ2mQ=
X-Gm-Gg: AZFdTZeKTOCrkbgAq5+aqtc8HPw7b62qUWmhaeOCcLAaDTenC+osnkQy+a/C0ZfTb98
	o6ltfJc4qIlagMafxnxymXoVb6vQDz/Sxvbxx3ccSemozFcpXEvGcVAFMT4p4aYL/+xoi7VNvNi
	a7KouIIZXrtMIO2GKAh7IPZZyQMWnkJ8PeE6/uJpSZIOp1HOc0WnVCe6x31z+gx4krsnNwK2fGh
	u+is5yUPVMyrvxJlav6l1Kktxe/Bto4Aaw2l0ufMUxNgBKIoUaEYByu+sUtuOAvgz9JHf3kqCpp
	XYIZC/27SWESoCVnYGYGPkAohvEOg5Ii1NO9CjsKR7fFjwIf/lkpwnYwGVsrlRbkdYn/ljEVAqs
	oHDb6XkW9OSuFGRdf5yJLAWcy7R956yHHcREAyjvlauWRBLibflZlYG8PNFqA
X-Received: by 2002:a17:90b:3e87:b0:3b0:9a1b:b708 with SMTP id
 98e67ed59e1d1-3b970211d28mr2440891a91.62.1797545735408; Thu, 17 Dec 2026
 14:15:35 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:33 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:33 -0800
X-Gm-Features: Aa3M54oVji_BkcP-lq-PvzTBVZZ9cXc8az9ChMUbr8viOsgt0lV8fc0rn5MBpAw
Message-ID: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
Subject: [PATCH 0/2] misc: fastrpc: fix Audio PD remote heap allocation and
 warm reboot
To: Srinivas Kandagatla <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jianping Li <jianping.li@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), the FastRPC driver assigns the Audio PD
reserved-memory region to the DSP during rpmsg probe without allocating
it from the device's DMA pool.  For reusable shared-dma-pool regions
backed by CMA, the pages remain in the buddy allocator as MIGRATE_CMA
while the DSP owns them; any HLOS access through CMA, dma-heap or page
migration then touches XPU-protected memory and can hard-lock a CPU.

Patch 1 allocates the entire region from the device DMA pool with
dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
qcom_scm_assign_mem(), verifies that the returned DMA address matches
the reserved-memory range, and returns and frees it on remove and probe
error.  The DMA pool field accesses are guarded by CONFIG_DMA_CMA and
CONFIG_DMA_DECLARE_COHERENT for randconfig builds, the DMA mask is set
before devm_of_reserved_mem_device_init(), and no-map reserved regions
without a DMA pool keep their previous handling.

Patch 2 handles warm reboot: driver remove does not run during reboot,
so a probe-time SCM assignment stays in place if the Audio PD never
received the heap.  A reboot notifier returns the unused region to the
HLOS and frees the DMA allocation, while leaving it assigned when the
Audio PD was initialized.  The release helper atomically checks and
detaches the region under cctx->lock, the static-process path rechecks
the region under the same lock, and fastrpc_rpmsg_remove() unregisters
the blocking reboot notifier before teardown.  The notifier is only
registered for channels with a cached remote heap, and unregistered
conditionally when notifier_call is set.

Base: char-misc-linus (fastrpc.c is identical to torvalds/linux master
at <426c963dc35117b206c5e74993efa201c8e8db85>).

Compatibility with char-misc-next: commit 5bdab8e3f765 ("misc: fastrpc:
map ADSP remote heap into remoteproc IOMMU domain") adds an IOMMU
mapping path and fastrpc_remote_heap_release(), and later char-misc-next
commits replace of_platform_populate() in probe, so this series does not
apply textually on top of char-misc-next.  When rebased, the
dma_alloc_attrs() allocation must happen before fastrpc_remote_heap_map()
as well, and the DMA buffer must be freed after
fastrpc_remote_heap_release() (which handles both IOMMU unmap and SCM
unassign).

Compile-tested with CONFIG_QCOM_FASTRPC=m for all four combinations of
CONFIG_DMA_CMA and CONFIG_DMA_DECLARE_COHERENT (both enabled, only CMA,
only coherent, both disabled), including W=1 builds.

The corresponding downstream implementation was tested on Xiaomi Mi Pad
5 Pro (xiaomi-elish, SM8250, CSOT panel) with Linux 7.3.8:
- Before the fix, accessing the 8 MiB reusable CMA adsp-rpc-remote-heap
  region hung CPUs; bisect narrowed it to that regression commit.
- With the fix, the 8 MiB region at 0xff800000 is allocated from the
  reusable CMA pool (adsp-rpc-remote-heap), with zero allocation
  failures, zero heap errors, and clean device stress.
- Two consecutive warm reboots succeeded cleanly (tested both with lockup
  detectors and netconsole enabled and with default boot parameters), and
  sustained storage/memory stress ran with zero lockups.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  misc: fastrpc: allocate reserved DMA pool before SCM assign
  misc: fastrpc: release unused remote heap on reboot

 drivers/misc/fastrpc.c | 204 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 172 insertions(+), 32 deletions(-)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1
