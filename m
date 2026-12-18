Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593237;
	b=kWW91pwMwjTxC18nDT9Ykp0YZfCDeRooTbnJNIrubKu/C+XzF3dAurjUg9k+fqFdOs1e
	 MnjmRuirDaOrGMKhhp9S7WmbXzXBDqBsodp7wBlUMKeq0Tp4zWv6mIlLGJ82IkN5dY3IP
	 ZtKlLIsO4rnOPwfB3zHpJ5VKdTExraGwLnfOvlcycce9HtZJSBGFIL/avOKJ0OmnKHf+7
	 /IHdzObjufWRhWCaUsQoo2frrDebCeKUVymt55FUPpUrkRpN7X6bdRWCbx/CddR+Lq2y1
	 WfzbcShVQ0cEtmsrSv8xlhJILMurSZviZ9CraFezY+G3aqHzI21AzE1zRVEvoXpfVwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hezpi9OmJSnmg1eH8xR2vd8jXVJWRCS0+F3juPNSTRQ=;
	b=JljCisbEDcLuVZrnlRUevR1NjmnoGZq3156NCuDZAoTkbH0iWw1v8HaxC6ya0LIG06Nj
	 IRZbhjuRcWOwspxCyiOCtTU56AgH+EamK2Q6tRJnpBaVruEFilLG9Gt5fBtixeqRz0DSZ
	 Z4TqLiz1OTp/TuXuPVzY96FP324MR9YSJ2eiGIOqZ/e1T5ckS3PG2MBKuMkWJ/Zx64uYk
	 V3DzLqlhlFvMTxFhnC1jhTgOuCWRzVo0wAyn61kaa0qtZXr+zPKlua2y+DweFyikSE3I1
	 x7RxMbJbSIy1mnwWrEqeyRuSmpR0ePkNcs7XeAHvDqlAlHOf4q1Bwu+CAedfB8D9+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us1al4yp;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7CB60A2630
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7CB60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us1al4yp
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so436118eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593236; x=1798198036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hezpi9OmJSnmg1eH8xR2vd8jXVJWRCS0+F3juPNSTRQ=;
        b=Us1al4ypZA4hEe+j5SzVWVsvxY8xyY3jBNKpDvTnHbhPgwL3b6DzohOQu4atP9oDbv
         hET+E0YNdtkJuI34RIsvdgNkMPnWvyhtEdIE2iq0UU8i4mwbwdQqRXJ49Nq6fKo4A8D5
         oVMLykaVS3j/hxJNHlYFi/t1TjVOdpg506MwJZ4RnBk+0UrM01i2UzFKIJjVvBnoqqin
         gocIMJrZXRJR05mQpYEqmYA7RxB+lHizncKdDKIe/tGSLFlZctb1VipV29Ujl7n5hslV
         +Gtgusii/hBmYjBOcEvncz0S4snuePhLvKwQgCKnX070KxiNVOunw16aUic7k8qmI2qD
         E3Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593236; x=1798198036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hezpi9OmJSnmg1eH8xR2vd8jXVJWRCS0+F3juPNSTRQ=;
        b=xwV8r6ZDmDFOCJv4+RrQ6BSSg+vDLOR1exiH+gJfJrt5MWqjP1kZAkRJto3JUacHvj
         SgS46K+pQZwrox1PKQWL13NgZPziENEJVM4ATRXT3TjRYZdnmTQsKpNzmskyXQ/8bTVg
         ZV8Sjb0t3bYIuCN7Btoq5Bh3+3PP7AJBWvm0ZVvwNorZADnH6v17vZtdNB+74NEgnZVD
         Zea23+i6CdhExldF+Rrzu6kbjMDWr65uo7LVC5BE8062aE1Uia620f2DePWz/+4lqBYW
         nvu0jZmt53Z7y1I+LWewAaOT5bumxIEUW4mQtFXyBOMPHQgaBURH7i0//YYlx7MPlHL4
         B1vg==
X-Forwarded-Encrypted: i=1; AL+hErGxJVMVflxNE/cqtIYxNgrcuHRquUoFqT48+Knq3vYty/MwQXsMH7+kl9jojjm4bGgv0fPrLe79C2lmIEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdkoBxGaHiVmAnRQQJrlXA06zw0r4G970i8gVcsieG+Px6qmHA
	+kCWZ9Xj//I8cmWeZ+AMFJ1PPLGsKjMZsxYHuvDvGprOuaBqxCyiMl0w
X-Gm-Gg: AZFdTZd3vtWdnk7B0q39WdUUufT4EZlSIxmo2wXdQTA259F6g01dkWPPkGcMtSocfcp
	/eM5rWqM6C5/ZvpAVLGCCwySdxvBjUphGufCelZsKdldseG4D1RmO4yUmuzHh9Im0/Xw7ugJ5Gc
	ajoAJsfL6YdrGxW1cwvOfafNz4n18I8Xtl4/hd9qekKdIEpIXDj3w/f1SKgHI3U8lWEG4vzWUbI
	xsctG8cuVYMJ1SSTZtKFS0xgRNvHh516x0PI6zyaIyOOKM0m7MryIZ+Y5uyyCRgVESnwe8fidPX
	KMV5/SWc8WoI0v8Zo3OlCfZbhXBN9TMHTIm384RTrNfgiIDT1mBc/XpCVQHzUfPy4RTautMeM1W
	g0FMTRV2VyMX81pS/SmuVendIwsxFvgyXm/fb+fGJuGUALie+c8iYhUKE9Ol+DkrPMTKa6lNPAQ
	Vrc1HRpUXKST3AwJXpDZzIZMw3pGhHHnEG8Jjb5ib6EXk/Qj2FEpwv9Wbzm5QwBpvu5M0VTMTyG
	f/3i+bFHlYoID9XTu3wgA0iYPTuJFJtyd4bAc643/eUW71ZGRoX9M0VBw3JPhLmiq+8IUQClc93
	ldFcMFeQDYoh/uSAxrqPqL/tHsBAO8mFA+DH0q6q4jKSlTZc3eoGESsg7KLiad8kf9iBUTLLAxq
	xRHVzsW+5hcBatiWz6QFKg+xIuSOcYQuG/mKv/rLRrKL1Dr7/CqaUCfPrEHQ=
X-Received: by 2002:a05:7300:8191:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38a72681dbemr6407770eec.32.1797593235305;
        Fri, 18 Dec 2026 03:27:15 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26035979eec.2.2026.12.18.03.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:15 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ian Rogers <irogers@google.com>,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4] pps: reject N_PPS on pseudo-terminals
Date: Fri, 18 Dec 2026 11:27:05 +0000
Message-ID: <20261218112706.58909-1-dennylin0707@gmail.com>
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

Attaching N_PPS to a PTY registers a PPS source even though PTYs do not
report DCD changes. An unprivileged user can exhaust the PPS source IDs
this way, causing registration of a real PPS source to fail with
-EBUSY.

Reject N_PPS on PTYs before allocating a source.

Fixes: a0880df0ccde ("pps: serial clients support")
Suggested-by: Rodolfo Giometti <giometti@enneenne.com>
Acked-by: Rodolfo Giometti <giometti@enneenne.com>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v4:
- Rebase on top of commit acbe2bb2cf7b ("pps: clients: ldisc: Fix
  uninitialized info.echo in pps_tty_open()"), no other change.

v3: https://lore.kernel.org/r/20261120101439.45490-1-dennylin0707@gmail.com
v2: https://lore.kernel.org/r/20261111132709.5959-1-dennylin0707@gmail.com
v1: https://lore.kernel.org/r/20261107211753.75932-1-dennylin0707@gmail.com

 drivers/pps/clients/pps-ldisc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pps/clients/pps-ldisc.c b/drivers/pps/clients/pps-ldisc.c
index dc24b2a32236..49b15fbfa080 100644
--- a/drivers/pps/clients/pps-ldisc.c
+++ b/drivers/pps/clients/pps-ldisc.c
@@ -51,6 +51,9 @@ static int pps_tty_open(struct tty_struct *tty)
 	struct pps_device *pps;
 	int ret;
 
+	if (drv->type == TTY_DRIVER_TYPE_PTY)
+		return -EINVAL;
+
 	snprintf(info.name, PPS_MAX_NAME_LEN, "%s%d", drv->driver_name, index);
 	snprintf(info.path, PPS_MAX_NAME_LEN, "/dev/%s%d", drv->name, index);
 
-- 
2.43.0

