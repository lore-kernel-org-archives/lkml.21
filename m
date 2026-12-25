Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798240365;
	b=Ki+RKIbVj9wJqvoviO0DFqnjMO7zyu4ZVok1q5DicA/t+gugb8bS6hP0OVbYhkP6cZMP
	 eaWONo8J/OnmL2H7o0pD+go7TcKBIB6bkCMHi1QEOi7CAKxohVBrUPL9er8Y2hAV3vGLG
	 P3h71mbOe9mbyEHyX1NdSnbuuv0yYophSUSOnAmTZSOM+9zADevY5LSv6l6Z99swP9A9A
	 xvMf6WApzTqrMIHUF1KZTZI2k2KfEQBk3vwK7/9CzUKxO7r872u2mC3ppCj/tt+NW3xaF
	 UqBu1BO6gzXEFwmgCzPOIFBveCUxYnACjVFdNjU1wyVzkuYcuPYC5+usxgj20w4ZiDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798240365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=;
	b=2KY/K4Vfvb23CqlRtQIIUl7vMJcFwe920PlETi77FvANKbEzakKPPPb3BwLnrMeb4bXy
	 NIo/Ko6EcliW9EU+K1kNn6jG1c+5hotf+aN5c3WCJs25YPBwAH+JCkPV0iRCMGNlhgaN+
	 c3WIUyDFH3Y0d/XqeO9prSq3yXj38LRhPmpozJRHLtmGuS0Zt4c1RBqZREkTqHyKHltyg
	 mPv3OKn1WQFdq/dLW+JgDs5XIoig5nIEUkSz0LdiSCHskEJDLkKQRMOypFLKdE4X58ZuE
	 JUVBNynY+b6PhSaw0TLb42DhwnT5i8upQNg27mooQQEg5uBP+ZPgrRhckXMaIaOj50w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mw1K82/N";
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53486606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53486606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mw1K82/N
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1397ad3d891so966602c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798240364; x=1798845164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=;
        b=Mw1K82/NfELmOAtOqYmbTpnCtVEcPw29vaigApYFDDxCaCKyYgHiv7T9PXfKfcuxOI
         /MUgNRUgWZPyQdj6qwIji3Rbym4RmWHjQUG1A5QNlyUNo0tpLiAohPwgdiM8r+4GksiU
         iAiGXYlgza8/Cctg7aCXe567beiQRt/4YJwqjjBYQDXsYr/0DSGeDV1Ev6X+rkwBFAxL
         ram+kBq9S/RZbE0Sz2ue+WJS/Pm7Wt+OJe3Nvn8XpPINkr4m7tilyQL9F9TnQ6K+U5bH
         Ma98fVq6ffYe/SCq2Xa30po877p5v7zzVzh1Efma8cdis+8beTOKctJsvA4f8Dpr8Ap3
         7SkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798240364; x=1798845164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=;
        b=O6yjfFROXcvIC+sTCgnvc4/jx0Vpdd54oHmp1Q3tTjrf6z+hC8I4x4LTm1cBRr7cyA
         ydv925HqLn4XMs66yHp4j0Ur/doQZbiT2tsJrcimMKWbF51KrDHt/wn9O+9MYtsOrMN6
         Hn59ILzQZhb5uL+xyrcDSYuM7F8YzXM1ZE34VIt+J8pTcf/E0qjAvi852+b0CvN0fE/W
         /Ndn0dw08tnu7XIvy2J8appSzcgDwHD7R0vWvPpf79qmgWALZWm52nOmoXKQP0JF6vuy
         kMMLL8jziouMSjrbYhNmYUWke8t1hom/wRj5dVc50C1xkZN/qoLl8rK9lWVWQOlvjJXh
         giVA==
X-Forwarded-Encrypted: i=1; AL+hErHhaXKroLhD9C6RyMOJh/IpfHm4vy9oTdFY6EEAvhm2uJtJMG3A2mDijj1uR2XXcVFwovlUtFbAgfAQgM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl7bT1HM/zvTfDoPiTgBXdPJyvaQgDYosVAaj9H6+lZDIT0RXg
	NhZ45hPBS/PZo5f3F1D/3iDaGx1h9yCZPfLuf3ZhPwLq794M5HznC/Qk
X-Gm-Gg: AZFdTZeIoUUC4kwj/2bQN1lyprJ4lZeb0OFVM2ONsABBsyUCMS2bpOn+lW8T3Lzoolz
	i0RTvVJiNZ/A2ivKSpYfCTjjplriCDzDB02BHIlcIrtdWgupKAXFFjBLK8YLVdDnx5UiIHZMTQu
	VLUAArRb56jiVt2cQLNa1LHsRVPmaE+AynTxffLb0PYSH8CKlT4iOU551zBUXJQ8c3//h0IHhNV
	bEG4L1+zjQLIIpYB4gKq65S43PcagH5sYXMjyxlDjRf+8AGp0+MO5JhEBkoVWvPhXj96lCLt4IZ
	34TopgvEMF33Ng0bdVPu2pWB0RBerIwPvPV3/Nu9/sGqh4IkikxPbufgmkcwXBy5nqO/nv4hNL+
	hIrAhRucQDRLpUavyBh5rOiodEqQq09X/bVh/F9Nqw+PErWcW9C8/uSecyF5SRxQ7Wp/L//qBQe
	dP2bwSamovyeqhX4b2wM28VbWNn8yGWSYaCOJIqziwOjQ5Ic0cPTCVWQHO++fmx1uxx4gAG7lya
	hK5f+6Ak/aqnxEmFyX4XLRR50D3kvpe4Eqv9QdhZkaYHoORsaNtZg9jPxju7Jwf41cw93Mb/Tij
	m4Dhc8oJSc2hlmS1Zk3VwO8ZhBZ/hkj4bWVziF7JnvohiuCtjNBMWGtKOeyC4UN7hrscT4O2KUc
	85Xh7eK2F9R8lMUttzlYtcXa20ApO0cKOgrMgEaOcsW+do/80fuataoOyASSWDkcHixTnuHwgi5
	k7F41KiqU3J8sOAp6sDqI=
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr17215086eec.17.1798240364222;
        Fri, 25 Dec 2026 15:12:44 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm28373076eec.23.2026.12.25.15.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:12:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Balint Dobszay <balint.dobszay@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>,
	op-tee@lists.trustedfirmware.org,
	trusted-services@lists.trustedfirmware.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH] tee: tstee: reject an invoke request without parameters
Date: Fri, 25 Dec 2026 23:12:24 +0000
Message-ID: <20261225231224.25818-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

tstee_invoke_func() reads the shared memory ID and the request length
from param[0], but it never checks arg->num_params. When TEE_IOC_INVOKE
is called with num_params set to 0, tee_ioctl_invoke() does not allocate
the parameter array and passes NULL to the driver. If the session is
valid, this leads to a NULL pointer dereference.

To fix this, return -EINVAL when there are no parameters.

Fixes: c835e5a3153c ("tee: tstee: Add Trusted Services TEE driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/tee/tstee/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tee/tstee/core.c b/drivers/tee/tstee/core.c
index 79ae5d161638..1415673e7874 100644
--- a/drivers/tee/tstee/core.c
+++ b/drivers/tee/tstee/core.c
@@ -172,6 +172,9 @@ static int tstee_invoke_func(struct tee_context *ctx,
 	u64 handle;
 	u16 opcode;
 
+	if (!arg->num_params)
+		return -EINVAL;
+
 	xa_lock(&ctxdata->sess_list);
 	sess = xa_load(&ctxdata->sess_list, arg->session);
 
-- 
2.43.0

