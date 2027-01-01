Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808190;
	b=5oiJOKVJU8LbTvP/R8Uoh8SWAAh4xXzSsqihwukL4AybNmMJ4er7vbpauXa2tEP9M0pj
	 BbkP4OaH7nRlroCPl1VepGVk62aZGeiysUnGWGDzfUF7FRZ92vf3nIy+UzpuL4r1WE0Nh
	 iNP5uycMDC4Bal+9+1exKtJQbPNcNJaya0IjGWRFlWT5a+4O0J4vYBjm//hKWqz3sjSha
	 SioLgyA8vL7w7b6tDqwdl6TmClx3lDBdmZb4FALLum1ocBBfAE2YnUppFdw+ErbzZ4+vm
	 dWueGEJriHNB3Vgh9ZqyTD1Yh18R5UtrpVkLEz3kab9cX9wzDM7U1sZmP7iukltNBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808190;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Kc6OC8MuIttukBMuLc5ZE295T6CTcSy++8AseHGRgPo=;
	b=GVrKBXJJ4ZhvxlRwa1RxCGuQr0ztkUITSNTymtG5zzBoU0u+tw7Oq1CMHWvmqtfNlo2v
	 lvAVku704f0+p1+Rt7nBqpjJH5FVanuDuCS3m5jwAjimGxEEJAhF6PqF2s4HuJX+6IfWF
	 rTnuH91Y3QGa4NlG/yT7gCTb2IuVD30y6EZwAtQ3k3kv7Bi1C6uihm/HY64Wl5vGs+z/7
	 M1wrmV6Ru8Hrx3Ki08f8OqBabX2zX2MlC6EUYhFEyALmk7JA/gAoJsNawKq2WyugOj4D+
	 pkdkCr1p5bOAF4FIQFJ9nYsS9oC+qCmYsJJvrhLMYL1QlWXO/cfl9RPQ4SNu+LfVRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=G3UbztM3;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2A2606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2A2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=G3UbztM3
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f38d841;
	Fri, 1 Jan 2027 20:56:25 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] dlm: avoid WARN_ON on invalid userspace lock conversion arguments
Date: Fri,  1 Jan 2027 12:56:25 +0000
Message-Id: <20270101125625.903761-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2d152ac3103a2kunmf502a2dbaee86
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkNJVk9OTB5PH0NJHxpPHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=G3UbztM3i0z9GbkdEvJvGqVG6EpaMwRGWm9yK8XUIguE2Hy7yv7okZf9evbgfBi7HTM6kHB//AEjANDrfNqk6cHXxuYnXo927WEkkEBARFu4uFcmrSRuC5GpFp2avYck+ZJsnX83d4L9mX18ycl0/Vxr+XHJ9M97XNZwXWYkIFw=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=Kc6OC8MuIttukBMuLc5ZE295T6CTcSy++8AseHGRgPo=;
	h=date:mime-version:subject:message-id:from;

Commit 9ac8ba46a701 ("fs: dlm: handle -EINVAL as log_error()") added
WARN_ON(1) to the -EINVAL path in validate_lock_args() to catch buggy
in-kernel DLM callers.

However, userspace lock conversions via dlm_user_convert() also flow
into validate_lock_args() once the rsb is locked, where DLM_LKF_QUECVT
compatibility against lkb->lkb_grmode is checked via
__quecvt_compat_matrix. Any userspace caller holding a lock can send a
DLM_LKF_CONVERT | DLM_LKF_QUECVT request with an incompatible target
mode and directly trigger WARN_ON(1) (panicking the kernel when
panic_on_warn=1 is set).

Restrict the WARN_ON(1) and log_error() in validate_lock_args() to
in-kernel locks (!DLM_DFL_USER_BIT).

Fixes: 9ac8ba46a701 ("fs: dlm: handle -EINVAL as log_error()")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help minimize the standalone C reproducer
and draft the fix/changelog; all changes were manually reviewed and
verified in QEMU/KVM by the author (reproducer available upon request):

  WARNING: fs/dlm/lock.c:2875 at validate_lock_args+0x391/0xb80
  Call Trace:
   <TASK>
   convert_lock+0xf6/0x1a0
   dlm_user_convert+0x403/0x670
   device_write+0x17db/0x1f90
   </TASK>

 fs/dlm/lock.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e17..3fa6f17 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -2871,12 +2871,16 @@ static int validate_lock_args(struct dlm_ls *ls, struct dlm_lkb *lkb,
 	case 0:
 		break;
 	case -EINVAL:
-		/* annoy the user because dlm usage is wrong */
-		WARN_ON(1);
-		log_error(ls, "%s %d %x %x %x %d %d", __func__,
-			  rv, lkb->lkb_id, dlm_iflags_val(lkb), args->flags,
-			  lkb->lkb_status, lkb->lkb_wait_type);
-		break;
+		if (!test_bit(DLM_DFL_USER_BIT, &lkb->lkb_dflags)) {
+			/* annoy the user because dlm usage is wrong */
+			WARN_ON(1);
+			log_error(ls, "%s %d %x %x %x %d %d", __func__,
+				  rv, lkb->lkb_id, dlm_iflags_val(lkb),
+				  args->flags, lkb->lkb_status,
+				  lkb->lkb_wait_type);
+			break;
+		}
+		fallthrough;
 	default:
 		log_debug(ls, "%s %d %x %x %x %d %d", __func__,
 			  rv, lkb->lkb_id, dlm_iflags_val(lkb), args->flags,
-- 
2.34.1

