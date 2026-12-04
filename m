Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401709;
	b=Vdt7fq9FYc4i9bAC+BpkM46LvSieb8zHsIb6OSoNV9Zc668vWWCnIzyWyWtN8eyq976c
	 ikxo08+LapnecBbZ3YkHF+lBN0TaQmt3ASXcYjn95JakDNRgHEjIYqyezuaz4w/WiC4Cm
	 rxQNxZDCc8laN8EhZ+cVKH8Y0YWJ2UVO9PxTYFjLfcMPCoDV17qZbTIkrswHTedyDR5EZ
	 VSA2Q60VsNwNv9Wjh4JowwRtufPLe6JLwqeKve2iRFOpRCAFUw5UTBSY1ifEcqGU6E6+r
	 gZvjbTKlVCoTJZlI/NqXs2P2zYL8g7zqwAjfoC1AyZA8OhE8H7LVM+KyH7xgE+zaTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4z6uWqce1B/HNX6mSopCnI3FjHBBODysx6olXWL4Zd0=;
	b=mvypVZIvbSOTlj32nqpRfJbpKDCwWMBKmxf90dsly28hzeHUtT7N8PUUOdt+no+CNkc9
	 7orakfzUji3fuMgeObd+zUBF5xFIOavk2lzsrj0MggXrV5mxn2II8rHyt+fR1uBGFrAbc
	 ZuvaGC3zfe99npWvimhzWMPm2FNxeP1YH5opG/2zNjblsDrTL/asaVW9BciZg8Odq0k3v
	 vIfQU68FfGLQ6dUxgA0cxRnPfad4VnEQkCK+VWIxftSfcIme1u3SkOBSjLhK09dqvdJpa
	 BJFhAgJVwVxKiRebbpTvkTX2BK8sfYoVcU3jp7WcBCEpspWhw1KmQ1lR+u7sP1xjSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNgjIj3i;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2520F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2520F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNgjIj3i
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so1247985eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401708; x=1797006508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4z6uWqce1B/HNX6mSopCnI3FjHBBODysx6olXWL4Zd0=;
        b=VNgjIj3i6oqkmJLIM2XrPzcEIHPttdTR/n6llCVO2h7aUcQey7xfSdDAXwbTj3Srr7
         ExZ80B+0VdVlvuLN5WCQd7dqz3ULwmRBfa41T4ztmKPeXcm3wpn0Me7ZzFHX3TssFTOU
         H4GzxnwPGtmSlD8076IwflOLtX60bwTbFAK2qaXhf7vq4hy7esnoFLopqbgJvr6IDcrF
         kuUZnXdy9NdIamtCS52KwAVT6yQsNRJh2LQSZh/J5rOqVHbCxkPyNwswCDVFTMdxU/Uz
         JxeRWfYcClUsfuIQO15jL8YZjiVBuJf+jviKoxqN7FB7frCd9oDOnOAvYoD+A74QAzok
         vw7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401708; x=1797006508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4z6uWqce1B/HNX6mSopCnI3FjHBBODysx6olXWL4Zd0=;
        b=bB37phLKF1poVW2+AYVPghpVcvWiUm23GYSdyHtMxYg/eK2Yz6g1/rMZuK7Ib1g+og
         jYDyHH9j9p0uIe5lSRCpfETfHCN5mZpdgCSTDflU6NA8SaxNVuNRvHXPS7RIIF26sPb3
         tKn8uEyhmphpHOMR+3IG9utB/uFHsECw0uV1jVq/yIE1W2fbTUIHdfT6eRVUWasOJ/qr
         HBxitzY/SMciIL+cqrYgrMBKVKTPQtShjh0HQ+qP9iah93IR4IvXOD+fuL2HAsmMr/IJ
         b2zErYNtlgZmIY8c93LgaSaJKLnBLS156yXy7JEkF6REkVZM+rVKcRBBs+zzvyQFyOFD
         MqlA==
X-Forwarded-Encrypted: i=1; AL+hErFUYHQHS6c63ZqMBsbQrWNzQZeGVwg8v8InPG3aTQyZTfYp6UQQafJ+1x282byZ8WqJiR1BNicgsI7HrNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXwup0b2Vhf5/w5G2ASVDy5OekFnCna7Kprp5luP0NR6nW3Uo+
	BzdqOQAEQxbvrSG5uW7kbV9RPYL9FvhpdA7tmkz5uEBvH2l7k9B2sMshns/wPR+vsTlQEw==
X-Gm-Gg: AZFdTZewvWJUbvcB/fDa+jdwuZru8BjzXZ9uNixdpAjO34IqwEJSaBKMi2qIGtVBEE4
	gk18DKoXoRgJJDIPRY4789bwI7+EV6fhZAyDdwuWqMDjLMvZm7YoApELc6pSEnuGbsZYN7iiYRx
	t90OC8HsU5Dq9593wiR6fXMjksUVx9EYXAzmERksmbWvJbYSMofv6ycJAXJ05Ov42xTPjYmw2dM
	ATnjw+RJJSa5nmjt7QlOJ1hics6D59f4bnJT7xT9E5e67AM3sGGT+OY0o5JsYhEzhHyrs5nxHgp
	dbMKUrb4cYtlGL7QrPMmAA12ApZWAYjExPDZgSm3k9/iUWaPWrhSvej7FeArEyUnotGHn+YNsCm
	GAeP2PzmUODeMeUpNmpSUP5OsgDq1PXtkECMzAoTQAR27yODEoxAm5X0hzy1V69yUkXb5lT6AJJ
	hnrRFBOTAjwmRcA3r8sZHo7NfemTSbarofY7wXQq+E80h+QRJgn2RNzSF2MRgkO3Aaauh8y0KMX
	dAVJF3rlR3+yWjrSuHWrzwb9yDhx4Rsh904bNuC4m9KZtdRkZjUoIGZiU5oeYEWt4IP1eHIgyDB
	bfj1b69vdLRDNvEY8NURxgjiui9nWRmXmzEbqNAznm1lgYTaSoVFp9ibZRhqRYv2nT8Zroojz36
	Kq76SqdPCp5zr4WuVEjWyo6MSTNlQh3LjRd99NxM0i2pWfJEwAor/ALQZea8m2QtP3y+9FsuH3o
	TN/BXJ61j7N5w/1a+y9AUsm/EdJzAJNAWRlor602GTMg==
X-Received: by 2002:a05:7300:2d06:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-387521bed53mr3481671eec.23.1796401708210;
        Fri, 04 Dec 2026 08:28:28 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:27 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 2/6] iio: proximity: hx9023s: check the sampling frequency index
Date: Fri,  4 Dec 2026 21:57:59 +0530
Message-ID: <20261204162808.923774-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

hx9023s_get_samp_freq() uses the PRF_CFG register value as an index
into hx9023s_samp_freq_table[], which has 32 entries, without checking
it. The driver only writes valid indexes itself, but the configuration
file loaded by hx9023s_bin_load() writes arbitrary register/value pairs,
so PRF_CFG can hold any 8-bit value. Reading sampling_frequency then
reads past the end of the table and divides KILO by whatever it finds
there, which may be zero.

Return -EINVAL if the index is outside the table.

Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file parsing functionality")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 47b5d2675401..75873a09e5fe 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -682,6 +682,9 @@ static int hx9023s_get_samp_freq(struct hx9023s_data *data, int *val, int *val2)
 	if (ret)
 		return ret;
 
+	if (index >= ARRAY_SIZE(hx9023s_samp_freq_table))
+		return -EINVAL;
+
 	odr = hx9023s_samp_freq_table[index];
 	*val = KILO / odr;
 	*val2 = div_u64((KILO % odr) * MICRO, odr);
-- 
2.53.0

