Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743366;
	b=RbL4PC9hB7wNorIpFBvS/OBg+KVXkG4sv2Rw6AY4Gxu/mEJpAeFd4gQjmUlF2qoCD3R6
	 DInVLaha0JU3SDnEPFShuYsiCo2l8s7oVSE7jjQcmt9lbtmnCXIEvmPWl4DYzkNECo3NK
	 SGr+GQtBdHpz+5sV4a8uavounriFj3IyxAqj6a5Ges9bLr2RjXvA6c4hUszl1TZQwtyyS
	 /BRH86vcjtUYeOPx31bUhPQ68DjE4+cKUr7dBn1tPfNFRWsky7GR2QhkjA53YZ3wtXPrg
	 257ebzamJM1mj/s/q+gYvceneV09mq8NVbPDkRtwVF2b1vPa6cvBcpHQYrRdnBdKcxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
	b=uZ5L5bbSW0KpMTOdRWW3vtLfTNgqgwoM1EvaQorKoQyKu3vNvtcmBnd6FjcvxN07Z2D/
	 ZELYM2G1ZbyC4+6hDig7Bgs3mtPEltS+tdpQo5olEQZDVoYgyDt7opj2ewcBBjJNoJsmn
	 CWoI/SRvGNxDNbx+Tmd7IpqDLyep/+9pkNxLFVBMK/Wi4lxuZma/7YseHx6NFVy6yUvi1
	 JlfQjPAI8F4gy8Pkk0HeCTVr3g1g2R2xS2YKPFm1AbxwoLRPfQRaeEvvdlRgD9sl1u01m
	 kOFLepKPo5dJpivkUBM6cye8+BxYC/cWr5/Hc/+RKlD0reRbZGXH6sKXZRUtsaY9nQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnibKxRr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68AF606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68AF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnibKxRr
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-85ac281604dso2571141a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743364; cv=none;
        d=google.com; s=arc-20260327;
        b=Lw1K11wbKYPb8toC6QIv3V50IDJxNyIxAVY/A37lIwo/9e58mjHmD2LD4PD5busDh8
         vEtpwIGLMAnMgoOexZD7O4msNjEW498hdH2dXlHi/Yy3bgjc3l8caPB9HWPrMBcAwDuO
         M7Y00pnBs1Kr56abyUQ+P2BJdfK6Io54rjnU3qM6Po7A4H6oV3NA5Rf2WUbeCT1Ejd1Z
         G8TFxhPgfBfpVukXJ6d+dJLvoUw+C0iFG+8T5yaOVOX08ghlqMM9QcRFWHjUja6vU9rL
         iWZfvPUZbqAxNiJ0zpDc+l2unVJ3zyYr5GyMprjEal+FoH3fJcqxs5xbV6zue0RAALz7
         uLYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
        fh=7jbzZRoolA/lPrFCYto88KG4F64b7yOX9I8hDAuo+n4=;
        b=A7oskxhe8jAgNCpgy/JYoSY0tYcxusHPS1NSIOhFWCRHr67awRjZwtAC6cyn94M2mh
         74yALb5MaVamGQSUm+EZs5ZdvZ/RwlKEL0A30lrF0a8jUC2BUshEFmGSjX3PyJCvcpzN
         wBAgEuNPO9pCpDVupQarXYAck8GiEeAn3bWpbcsY3RBvhvFFX9OTXwqNNAIz2oAfpRoz
         cFkajxq+UVyuv5lHWmVc+5Coy/QgtzVFrLQeN8nItaXIFwzfUjihF5KEgCb4+fg8yd6x
         cca/f4wS15o9EcMcTmcShZVKGjv47ahnTYauYJfeWjnZXu7RF5xMvE4+8bECgyzE/i9C
         MXcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743364; x=1797348164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
        b=gnibKxRrC9mZ2hvjSdRM+UgelIRlLL7rvwwbmUFotu+O/OqKW2LU4AZzxlQZy6hlJL
         /8Ax7ohXagLLhlrg38M3ljYfw2K1+rkttZiNVK0iQKuvMtfAADuFqLO/JpuRKYrE+kzH
         Lahiz8VBPXkosIawBxay6NWfgN7bAGQKkIAhz8Kq77rNqqe7bNMvLbx9WmnlusrAD9cO
         ndkSl+oGGajWsuhhGq2+UWFvBAPlyhTrU1SPIb9L0bItEb71+FSosD8DdGKtmXjivTW5
         Kxvf0cy3ntuBqU4oWFPX5AafpDTlnQui+j67jlUVi4AmfdmSsdwMHlbImyfwkPFmE4KE
         IQkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743364; x=1797348164;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
        b=ISjOes41MFrmMuhI+tk0Px4LeyvdOD0hdpbWqHzGRwdKnVuLEMHr++UCKSY0fsHAzD
         /y1onh3XJAmZ/xiUftGMWKEPVT6bZIPZHZAdNGToXbNf5SMP96vlvCR6RnyGlLAW90Nd
         6jHyT0CNvsMTXRi1Jg2V+MwHJhT08bcxuR77Yj2HA4ZfF+VSnPYtKRz+GtUQ+AqGu2FU
         DYYpda12+YdL/GnBOv7t6IKt6LHlLaAbHVRDH0X07WoIVFT5jW+29ACYHZd4fgwdExmt
         57AWQ4mym3QbMaNTjbGYfl75iQdxG4UogV1GnyM6xuexBsevVVSYKSkbDKdyH78SWBhB
         FlMw==
X-Forwarded-Encrypted: i=1; AL+hErFuGJjzD+K5YYr57xaO1qckYB/xSiX13r5Xky0UCelBy6MI74lWeq12cg1V+jmNYQn6oegin2Iv2AQ8Iw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+B4a+lgq+JNswyfBWyOg/kMdqdR/H/rn4uRGomlvBOubqMzktT
	TsJT2t5PYP2J1BEaC/PkrQyQCqnHIAh7G9etg06zCVFSDxCTgHy1pDEG/1dHddARuf/QfelBhnf
	XBuGveLujyrEo/61za6Dast1ygdV2i7I=
X-Gm-Gg: AZFdTZeX3tDAFTwnm/9HGegt+OuOmKh4LltaBx5Wp8fFLVQX0CrxfpCBC3PYAgsTktw
	29YwbsaM8/MHfD2V5dzwDqfbSU39m0WGdWxxrlhgS6I/7kGVQ1V2G6i2sOkPl9igjrPMrUBP1J5
	EB2ivDj39CIhP+5S38Xs4lruBV0WkWqv8+DklVMu2LvnM77d03gXTh46qWszvAkVfRdmW5vlwZX
	VPHuqt63v3wSrCyrS2vTQuhvLEfNr6z5DHBODE4U7YH/87HMuAqe6PX/+SLn0oGFwgkzpOoTNoa
	5txBKR06dpLCSLwIJEr6vZdPelQYjG6pDBZdnMsMW7acug4u40RGFQ85hBkddlVz+neiAc6Kk3P
	PRzZMn8ZaPP9z77AtzkUq55AcjK6MUoozlLhtjHy8J2J2f2L/44j+sK+4A34=
X-Received: by 2002:a05:6820:339b:10b0:71b:c1a8:c924 with SMTP id
 006d021491bc7-71bf2072031mr8232510eaf.19.1796743364430; Tue, 08 Dec 2026
 07:22:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:22:43 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 07:22:43 -0800
X-Gm-Features: Aa3M54qVMk1MoPR7mBra5rFeEpnRtI-wiOVu9uO8cwKX9HdqBH9JIyRimwzaxg0
Message-ID: <CAOFUVe7JmbqJ5qspJ=bm3fow=Rw6=ze+eWGDzv+CJHaFQKZn5w@mail.gmail.com>
Subject: [PATCH] configfs-tsm: Reset cached report blob lengths on free
To: Alexey Kardashevskiy <aik@amd.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Lukas Wunner <lukas@wunner.de>
Cc: Dan Williams <dan.j.williams@intel.com>, Tom Lendacky <thomas.lendacky@amd.com>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When regenerating a TSM report in tsm_report_read(), the cached
outblob, auxblob, and manifestblob buffers are freed and cleared to
NULL, but their corresponding *_len fields retain the previous
generation's lengths.

If a provider succeeds without populating an optional blob (for example,
sev_report_new() or sev_svsm_report_new() returning 0 when a subsequent
request receives an empty certificate table), report->auxblob remains
NULL while report->auxblob_len stays non-zero. A subsequent read of
auxblob then passes a NULL source pointer with a non-zero length to
memory_read_from_buffer() in __read_report(), triggering a kernel NULL
pointer dereference.

Zero outblob_len, auxblob_len, and manifestblob_len when clearing the
cached pointers in tsm_report_read().

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for
attestation reports")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error").

Reproduced the NULL pointer dereference live on an AMD EPYC 9474F SEV-SNP
guest (6.8 kernel, unmodified tsm/sev-guest) by populating a 4096-byte
certificate table on generation 1 and returning an empty certificate table
on generation 2, then reading auxblob (Oops in memcpy+0x8/0x10 <-
memory_read_from_buffer <- read_cached_report <- tsm_report_auxblob_read,
RSI=0, RDX=0x1000, CR2=0).

Found during AI-assisted code review; root cause, bare-metal Oops
reproduction, and fix were manually verified.

 drivers/virt/coco/guest/report.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/coco/guest/report.c b/drivers/virt/coco/guest/report.c
index ad400fbe53f0..ff3dd6065b5a 100644
--- a/drivers/virt/coco/guest/report.c
+++ b/drivers/virt/coco/guest/report.c
@@ -308,8 +308,11 @@ static ssize_t tsm_report_read(struct tsm_report
*report, void *buf,
 	kvfree(report->auxblob);
 	kvfree(report->manifestblob);
 	report->outblob = NULL;
+	report->outblob_len = 0;
 	report->auxblob = NULL;
+	report->auxblob_len = 0;
 	report->manifestblob = NULL;
+	report->manifestblob_len = 0;
 	rc = ops->report_new(report, provider.data);
 	if (rc < 0)
 		return rc;
-- 
2.56.1
