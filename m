Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613670;
	b=Tso/k6S9jrh6CKnwwmkw3W4vSHO8mD8xZpRbnDtwfUWOfG2CrHDMWl/+FKGb3PIEwRKm
	 6lXlEppiXAucYMddPU5DjckEOI91TW3Xzt5P6mOdVRZwbpri8SVr1/JTdEVPeVLroX4Tc
	 Ku5fQ4bpxozCH0vt45ex/PXHESZBsg3ALP2kWoq51sMi9QA4us6E1FgK8nv2cIEKcwoJS
	 cGRmpE5MbKSReIIrNwY8nB/krvmPy3BXb60ZQP1poILNFZ9r/zWa9SxJivcHOpMPatjVP
	 h7+nRRAic8UciSzgEf0S+hMNQN5jklXtm8xh0LPM+DgFYW8LFFMa9zmfMDhFG5tW+BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rmQZB4JqubKnhCjxckgos+o5xDygRlgkiHzBBLdJuA0=;
	b=AQHINo2rxv2zr0lQHOv4CX7aqO7X4z4DWXtmpgPS0IvmpkCeYAjhuT8cVr7rezju+ixm
	 IrXWUUNdn3hPoweMJnGsav8f0eAhPqQC1ggJwTipziX4QjffRBnF1TBFYp/Aw/xD6AZTm
	 SJ89E1FjxpI5AI46+erhLw2rAvS3yhqSaDWJ/JsI+tIhF4kQNfOGb3vm/tb1dcZEh1Wsh
	 vH9t+LTX1RtcH1EZW8J6IKvROsb+2vpLu9T8yQMv6Lhg7dOz4mdIJtt3BMoqDOIWz9Vk5
	 m0CRBd0yocCrws3QcCYAfu9aR0UNZzSHZXpHuBf2sbKB84hcBdfG+D13ELAQXuFgoTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqkIxHx8;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA08606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA08606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqkIxHx8
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1056872b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613670; x=1798218470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmQZB4JqubKnhCjxckgos+o5xDygRlgkiHzBBLdJuA0=;
        b=FqkIxHx8lX5sW2uGu462VXCEyGXBsd4g6W/GfKLH8LgP8oCoqy/2mh98AX+il92TXw
         CGHzdPNTeFJ6NQorSxUcCHBS3NTo/bLu6YJDlnGY+ArQo9VGEQlrO8oyuvYNXjFPXN3P
         KrbOLN9powTOE5O1Ehgdpguz++M/HMWMFGXHWzz2VSaLJAOMxI4h7v6Zv0j72P1wNQOg
         sfl5EfaQ13/RHYIpunC4u6zmufSTmWmdXRK1F/ehG/4nERfz3BzsAanLeDvWIDwC9z2U
         +TFzP7hGSMzZy9D0xTEm03zcEDT2aACGDKWgmeRK6Ec00rn46/y5jSGI7xgR6+DGqkob
         vxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613670; x=1798218470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmQZB4JqubKnhCjxckgos+o5xDygRlgkiHzBBLdJuA0=;
        b=Rz4D1R8OnZIzxR79PJLnk5OxxVPdY2cJXWnppCD2QnBHAD+lyb76MFqe2rhKDZ+ClM
         PmEeyXBDls3l1+UaQZ/lwK3Kjwwp/hlc/G+hOpVO59ZrtYyritJKdduI123Tri46SZxr
         Du5/Ilj/AcoOkep9vFHpY7XLJrU+5H6Wu6qk9e3cWlmbs1EBEVH0Gzy0fMWIn9u/AVm9
         KsGLW7UiguaJJ9VsGhFSLK9juJNZ2KZ4aVCd2uVKoC8F9mn17t7FvNTpg3Lqej+x5Tvb
         2yEtKgaS8Sfwoo7DBCI0qPPAqYnNE6ZkVJhjeNCGErZELgBTmSMe8p6kNRYMr+dilDF4
         HW6g==
X-Forwarded-Encrypted: i=1; AL+hErFQNCthUZoDdoMYWYdnDsCUgHj87vMTaFJraEmA3u+W7+C1rhBFEiie77FfI/UJtClfjgGHM3GhYsxlsTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlhAT0Ltl0/cKADPbRYhPG/IUCiziudwDctjQGeQREywzKG0B5
	Me33Rp42ln1D+RNAljsoNNmwCbUVLgbGdWqxz09cpjcAYD/cRQv3YFAq
X-Gm-Gg: AZFdTZdTAnub6swGp8sLUH9hasomDGmpVcD/zpYfFG1wf1E9isjpquBfUUOC8hpiYBu
	z6Aw8BmQnVp03bgEeKRnuljr2iDQIdioCzGiJZg4EfUh4EeZUTa/6z3LCgJGlIuZDkJpuivu+J4
	thDXTjZcTTD5wWa/59VleEnCq9bkBATAXXA4m7JoZZ09KfeYCC3g6HGnD14EO7rir6i4I0FAGS/
	T5o/TRl15J82g4k4+vWhiptS1+Ee9MmNB4q7W5pn31axGJiyOcrQUmKNGLsJM1eOpk4+KbdUdj5
	uSTvLbL4nImG0I0OmME2phA3C+YvprL0dRxAAQFX131zaGidboyDG5c6+4QwgsUESeGEI7t7i4d
	U0syDJW2+nHrRFi5ns7C9t65o907e0U9f+d7TaYJHMBrSzqfrINeCyDYGt+ylILRCNMs+8T85bb
	IvWKZvziA8NGHpGaYERtdiL6hE5m77Hy2Fzg9j3OhNtbLVZimtmWbosuiMSBvCMoVRXL8Jcy/S8
	RYU9cdo2UBRVufL3bqJacRBcN1ll+FI7dKYMwiOZYudnXmxSFor4LydDLQH1jsrHyQcBfKM3lO5
	wBitJBg4AcZaaPmR7SKyI2iCLrcTsd2aWRqegluy0nEgAaVgCGBGg26ge18NX14HZxxzlkVa64X
	CCNrGOGQD7lQ1cd8c3RGLP586rKbsvZ9N2g==
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr4841859a91.29.1797613669740;
        Fri, 18 Dec 2026 09:07:49 -0800 (PST)
Received: from DESKTOP-GS8NDGJ.tail1c3199.ts.net ([150.117.25.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6aa88ccsm367299a91.14.2026.12.18.09.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:49 -0800 (PST)
From: Tommy Hsu <toy26zq@gmail.com>
To: linux-media@vger.kernel.org
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Tommy Hsu <toy26zq@gmail.com>
Subject: [PATCH 1/2] media: synopsys: dw-mipi-csi2rx: Honour the stream in enum_mbus_code
Date: Sat, 19 Dec 2026 01:07:39 +0800
Message-ID: <20261218170740.14325-2-toy26zq@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218170740.14325-1-toy26zq@gmail.com>
References: <20261218170740.14325-1-toy26zq@gmail.com>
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

The driver supports routing, but on the source pad
dw_mipi_csi2rx_enum_mbus_code() ignores code->stream and always reports
the format of sink stream 0.

With non-identity routing this returns the code of the wrong stream. If
the routing table has no sink stream 0, v4l2_subdev_state_get_format()
returns NULL and the dereference crashes the kernel.

Look up the format on the other end of the route for the requested
source stream instead, and return -EINVAL if there is no such route.

The bug was found and this fix was written with the help of an AI
assistant (Claude, by Anthropic). I reviewed the change and
compile-tested it; it was not tested on hardware.

Fixes: 355a11004066 ("media: synopsys: add driver for the designware mipi csi-2 receiver")
Signed-off-by: Tommy Hsu <toy26zq@gmail.com>
---
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 745a180a1..62a1f1759 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -466,15 +466,20 @@ dw_mipi_csi2rx_enum_mbus_code(struct v4l2_subdev *sd,
 			      struct v4l2_subdev_mbus_code_enum *code)
 {
 	struct dw_mipi_csi2rx_device *csi2 = to_csi2(sd);
+	struct v4l2_mbus_framefmt *fmt;
 
 	switch (code->pad) {
 	case DW_MIPI_CSI2RX_PAD_SRC:
 		if (code->index)
 			return -EINVAL;
 
-		code->code =
-			v4l2_subdev_state_get_format(sd_state,
-						     DW_MIPI_CSI2RX_PAD_SINK)->code;
+		fmt = v4l2_subdev_state_get_opposite_stream_format(sd_state,
+								   code->pad,
+								   code->stream);
+		if (!fmt)
+			return -EINVAL;
+
+		code->code = fmt->code;
 
 		return 0;
 	case DW_MIPI_CSI2RX_PAD_SINK:
-- 
2.53.0

