Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411180;
	b=Hf0FcGREM1bUMY8v/L89nAiivOe4ajb98sVIoNZEqs2JWFWLXOwZFHb9DTwYRIa6o9LL
	 wnfLLUCq/EwKV4Vz9CH7D90FlkXIk/F6TDdPeulpmL9/ZbEDTo+Fr90ZYoYCMA9hbWPal
	 yv6KHWEdZAFGi7vREQvpff5PGepEM4ZO+FAg48hN9px3fOxZpFpIHV7ImmYyjeNK3pxEI
	 TTS+cQHHpYJJYvEe5giWee9X6iOVJUg369AQC2c+1jr5l2x2Dhv3chiHW+4PSueotpP9/
	 dwcOwgzRVVsDh2m3a3GbXLAvmHnArG/aZhaOPCRxEBpbY/05UmTs3b/ekBU8IqYvtRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
	b=TSJPxIByXhNb/fIBE47LML2OgLndBhW2YzuCsD52wGZe9TjMY3exgLC1vFKuvM7Ip7AP
	 qGeZVLg10xNPlYW+4RTCWcWkrW9MDvVQhH/kw7icxtjJUilnNSN2ep3T6SDtps9L7WHtY
	 W7YTl6y48mKYPa+vjp3QR3dtIKHcLl0qzwt3zLc8yhCkTliMU5KzAFMojNAN/9zxwM5ZS
	 DEhv51+EILpOo+IGMzT/ETaTmd+tyrTpduBdMAFlwZnJhAvEQft3ychHCOoICAaoK93nC
	 bKXM5l3Q1L3U9Hzg+43HNPLg97+a4y4IF7I+Q2UXgRXeIvJqk1qmpU4FLHIoqmxN2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+TluDa0;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9DB606A683
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9DB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+TluDa0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so2911034eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411179; x=1797015979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=e+TluDa0YWXBFu4ETHGE4MsRs48Tz6PSuHLjh9aKBKhJ6RVhtv7JVAsFBjctRjmhV0
         0IlGursjcVZxMnt5L9PGdUUnN9toYXz7B3Xe9DyAVPGujCkdOEUm9vF9Dxcaq214OEhU
         txfUFzy8XwFEcyxyRB3Cj4G45I8qxCJShvTnAl7nwGUg/v9yeeUQk//5rbW2dP34NNMN
         DfpT6izP/AgtTSbb6f9CvRpW/bCjXIXTXQ5Xw5aUoLuNMlHtbC1V7osd2HLSbGFzI/Wv
         vLlMpM/gMqJY1pM3sKx0xEPRA/8bUD7Xff9secsEourR95bA41YeZfc8BRB/InWIcPKL
         O5Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411179; x=1797015979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=UuvdiXY2PAGaZ8T9zOcCWdQLytBNe+CjppSGngl/Jj/WbX4mxFonnaA/prUHiP/uvd
         eBn+Erp8mwtwKBB94wNBcp4jNAVmB7bS3ue+l+FCiHFFkIy/N0nz5pU+JxgQDZ2cAscO
         i/N6GLcRLO9bJxsHQInvboSF5WC0TKhBQu00NTH+DI4r4p5bdNDRHVEJKL66nSAKu163
         7g+tf3mlQ0Uj4n7kfIMzvLhztryD6xusjgTlL++fT0yo7IRmWEyxI7t2AOt6y0v7JNqR
         qSDKBPS1Vkhca2Ke3tKL4vr2vNY/Ps4yAcrQmNUsNl1bOpLDWjM7Hmbykl0SoTe4jkYr
         dIIQ==
X-Forwarded-Encrypted: i=1; AL+hErFdeKkRiNLkjBsRigSTfJn+1V8WDLtvssG0YJDlL+G1RVwDHVgHhZtx1aHiaGIuFtEXjXh8VKZffj3uzkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYIEvon3Sn95LJ52CflYLjgNbpGPFyjsMaBAajtk1zDraLaI/2
	5ORO/DYdYAR9OPUlNCMl6IQrj2f5VCxa5B8VN4Ff6UAX2I/t8osoaFFc
X-Gm-Gg: AZFdTZffPupMT4UIVQarCE0jvA5S1kmY+76YNx3nO4dOkbTsaRt6rzI83h1KRd4KNzg
	EW/VksrBoy7CmE6PtBRYC4GgmYQLpK6+FEnqX92L3pW3XikiajphuY/Mj4tma1F26VpsIvB/QHN
	kCjZMOyfK2OyBE/9sZR3s97Hn8xGIeswaryWIdxMFv06817EYmfiEEhh48V3lbjuixboIFWuwDm
	NEaYfSn4ONHE/GYIgTpeRsgbVq57XT3GQBmskglG9oUHhwptcaZ5fq74hiI1Hl2eaoNTPChJd39
	Z0GaGTkzmzRQuw9L4vYhFNyf4DvL+Vcw/WqKP93FNX+NT7bPCpD8O5nSkWhe4Arzt1DfXFblT9G
	mhaSdBlu60AsafHbzrvoN5YeA7FxXdDwmq+Tlz5G3MxyMxjTt8GP7UvEEaDSujpc/FVM3hNLDVu
	UQBd167fSvrqGSqLp4M8BWoYahrMhH+sM9nqQ9EarlBZL5NVQxt919OxTnYr6iRKsF/UmghqPSp
	ATg6dsGafz2MXNzttXCNPiiXooo6kPdaq0+WY2P2OaUjPorJHhK+okDZzpOEU0nZO5Bl1TH2oeK
	XmOmTnVgLcQl3i6CT+LnVMbYV0iEatjNJr9MI4XaFuXDay+JhlZo2/PnDsIDFYCwRG/h9Plo+Fb
	VL4rQO6IcXSnhKlv+MKD1nwM9IZpF
X-Received: by 2002:a05:7301:7109:b0:387:5351:9efb with SMTP id 5a478bee46e88-38753519f56mr2493650eec.32.1796411179053;
        Fri, 04 Dec 2026 11:06:19 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm10400518eec.5.2026.12.04.11.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:06:18 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v10 2/2] tc: pie: print avg_dq_rate in human-readable format
Date: Sat,  5 Dec 2026 00:35:38 +0530
Message-Id: <20261204190538.642275-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190538.642275-1-hemendranaik@gmail.com>
References: <20261204190538.642275-1-hemendranaik@gmail.com>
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

Print avg_dq_rate using tc_print_rate() instead of displaying the
raw bytes/second value.

This converts the kernel-provided rate to a human-readable bits/second
string (for example, 10742Kbit), consistent with how other tc
schedulers display rate statistics.

Update the tc-pie(8) example to match the new output format.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 man/man8/tc-pie.8 | 2 +-
 tc/q_pie.c        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/man/man8/tc-pie.8 b/man/man8/tc-pie.8
index 5a8c7820..ec0d4af2 100644
--- a/man/man8/tc-pie.8
+++ b/man/man8/tc-pie.8
@@ -115,7 +115,7 @@ is turned off.
    qdisc pie 8036: dev eth0 root refcnt 2 limit 1000p target 15.0ms tupdate 16.0ms alpha 2 beta 20
     Sent 63947420 bytes 42414 pkt (dropped 41, overlimits 0 requeues 0)
     backlog 271006b 179p requeues 0
-     prob 0.000092 delay 22200us avg_dq_rate 12145996
+     prob 0.000092 delay 22200us avg_dq_rate 10742Kbit
      pkts_in 41 overlimit 343 dropped 0 maxq 50 ecn_mark 0
 
  # tc qdisc add dev eth0 root pie limit 100 target 20ms tupdate 30ms ecn
diff --git a/tc/q_pie.c b/tc/q_pie.c
index 04c9aa61..97690d49 100644
--- a/tc/q_pie.c
+++ b/tc/q_pie.c
@@ -220,8 +220,8 @@ static int pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 	print_string(PRINT_FP, NULL, " delay %s", sprint_time(st->delay, b1));
 
 	if (st->dq_rate_estimating)
-		print_uint(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %u",
-			   st->avg_dq_rate);
+		tc_print_rate(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %s",
+			      st->avg_dq_rate);
 
 	print_nl();
 	print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u", st->packets_in);
-- 
2.34.1

