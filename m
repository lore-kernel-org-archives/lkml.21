Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093105;
	b=IEWSTk2wBMPwrJ9uUROt+JJfdOTj4Ikm7JKWSPZ9k+ew2z2e8BuQndADZp9M53ly5xEy
	 bdkFcBC/fMJkVB0h3NQpVqm5wZPlHmaDiIOMmdFwqryhCkz+1A7QRGZTUSmQlnlq5ysnC
	 GJP7Du3ze0Kr2m3N0mVke1vcikjFHS/RJyiZo59PPKCQ+KIlF3i1RrnxEOuEUKYP6Z7bJ
	 PEsQQGXCJ6bWeZq8XrEPzGQGVurcXqwCuiYBimsqTPpA5KMEeCmMMiN7tf4ZngAj/icNO
	 Xma5Dt54UFCC94Z9XPo3W+fFR5UDZNjBeNiNgTlQBIBR3smXNuuidJMRZT19scDntbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Y76qNS5cViBVcTCFRINte3jlSvGO43M6mvwitJkhG0=;
	b=2MBEf5N218xrNtgFtuFKIxxvftF7Orb68/zVU/IaZ7XSRIVbUS+LLARSW8iLBGmiLH60
	 S1IMxzqRKK+dWTmqCtxpXKQ478GqmU+ElK+rFF2FcXQzU0DJXB5Dyf8Ove+Fqhzq7rRHL
	 1mjXArq1+xAKheky8vdS1KtPJ/vcd/VUgKvkyLXOd8y50LzaNlJPioTFCuNyHAu6xY926
	 c17FjA10NojIIAPWlnuV47FiIP6IAyT5+vXGyCp5xvigLUQRpfSswCR+3pZH8Esf0PuvW
	 ibz2sNQxjJLAi19fpe4757KWvB20XpY8KrUZyDEBVw3pddzww2sgZq24UoODzkmkDdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8FHeKgz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDB2606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8FHeKgz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33c10faf6easo141527eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093104; x=1797697904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Y76qNS5cViBVcTCFRINte3jlSvGO43M6mvwitJkhG0=;
        b=K8FHeKgzzX+a4gU2sGUgav6qMJVPu9PHo739Q9amJ4aC3mD2buUKCHywtW1dspa1aI
         S6LBo6COvcm1UKjt8dLbSTKGeMrzBQP88e+nS9pkzbmE5M+z0Nm+JbG4ue2V6CCVPiiv
         +veu1624hZjZiFfIs8y9e71MKk8muozf8qGSushvFfbacSb8gBZrZcQc35WDLTuEM0qj
         FTJ2Yaqxjdt44sTBxiAtQV/6mHXDayaSuQwcTgCbAj+sj8E19gnQ82BnPsi74Er8qrAD
         I58i1dFwr+NElNebhxvd2FhJFNCJtZHvDHqBUZckW229FW3Zp/FHbG3WJuaTMOSYQnNa
         meLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093104; x=1797697904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Y76qNS5cViBVcTCFRINte3jlSvGO43M6mvwitJkhG0=;
        b=FC5wAS1tp+dmivGDBUcepwqaejSRLavmbouloBuJvE1WjEuo5pkQJAAegJl7XhgAsd
         7WffTdphaAgUjmNxb19QkWHloEUIwcliD3jdJsl4TAFu6F/jKoIhE54x8aar2WAN7A7e
         IKNAGwKwN+mY2I5AjIuVxTwsyM3BvGyGU1xwt298akeXIDJ4Y/xUNVAwe1tc62rYx4Ea
         +ma7F5wEVpHaDY1KdSB8I7xW3MhwOG3/fTs3rdIqKRdAzgtCvMqJgOF7huoIpKPQSdx/
         y/Hd2Z216A3XgCPlnuAoC5S3X+nyqQqxsFSBcBNy30qPGX6qLcZgF4rTAhMI3jYkJeKi
         XJ2g==
X-Forwarded-Encrypted: i=1; AL+hErHcNZtN8X14XXiquaO0L8myj/tPNghBeny2Z+cH5WqlFEx5p2tKbb1x9HRiOiwGq5O0TT6GkMoMHzu4jOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe18ezBJcI7Id9vHZUW8C0tMsTCRjtVP3trtKh//Ns6jY9BMc1
	1rv9KFGgN1rmIUskyFCQbB+r8W7k+YrE82mHqBgRAwISo70wIZA6TdO5
X-Gm-Gg: AZFdTZd8WDmdIDT05UkZOreD44KwnO9WiUzMduXT/yi6N6xR6+9PuG0J6O/DDMsugk3
	7KvmYmAF/evGGqnIDcuGOgfCul/nVVEhz1BByxbFNSQSzVGfMQZFrBLfokZoS/tlyJbCVwtD/O8
	kH4Bu1aiIMXDEa9UO+ujO4A1XrNoHWyTUQBI+0w98TaHJTIlEprNGMBwymghMu8ttxe4L0NX+ni
	2x9/i42VpYrIKdbHCbi8Rs3H7WDx/qrPprI7zX8mCmLBF8sYQ3xhlemAJCZJCdGtGJ9ocq49F+F
	k9tAsA0Aa02T0O8rsRhjNJoJTUNDzLvc7qmCQWL+HKQTSIpuhLmZtW3hU8qnRwZR26pUSO5w37H
	0jUTzyqqalWozfv9fqRzbetvRv4M9uzQDZsRxRfSSiJojr5vLP1IkkR9C8miK3NbMzgmaqCZkD4
	lAWLeXWSZSJ8MT5eDftFbERMM9KPhwoAoZv4bOZwBTt3WH1T+9Hs8w5dV3s2w9zbWKMqCxQY9/q
	1Mh/5cg3ztxsVuYVPWQ9hUeQ2u8T6E+N6KRhSJoCVDVCVBWtmIvP48uSxn7JI/Mb1SQ6KMvNMGt
	beVb5Ot0IsB8PABUdeJOd54JELdPqzFDpO1NbQfY9vzrB4vDOLu1QB5Rg1tKIVtjEC+paCFrqi+
	rIDiqmmUcKIqmKwmtoT2OeI6eLNdhADxI1OCccrjx24332zvB4OAuwgIIbgXo1BGhRbFnrWE5a6
	LuGZpFg14=
X-Received: by 2002:a05:693c:87d6:10b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389f480adc5mr3040705eec.2.1797093103762;
        Sat, 12 Dec 2026 08:31:43 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm8558267eec.5.2026.12.12.08.31.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:31:43 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2 2/2] iio: temperature: tmp007: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 22:00:50 +0530
Message-ID: <20261212163050.98529-3-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
References: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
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

tmp007_read_raw() takes the conversion-rate field (bits 11:9 of the
configuration register, which probe reads from the chip) and uses it to
index tmp007_avgs[], a table of five rows. The field is three bits wide,
so a chip that holds 5, 6 or 7 there sends a read of sampling_frequency
past the end of the table, and sysfs reports whatever follows it.

Return -EINVAL for a rate the table does not describe.

Fixes: 948b707df8d2 ("iio:temperature: Add support for TI TMP007 sensor")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/temperature/tmp007.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/temperature/tmp007.c b/drivers/iio/temperature/tmp007.c
index 4e743424f..32a399875 100644
--- a/drivers/iio/temperature/tmp007.c
+++ b/drivers/iio/temperature/tmp007.c
@@ -133,6 +133,8 @@ static int tmp007_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		conv_rate = (data->config & TMP007_CONFIG_CR_MASK)
 				>> TMP007_CONFIG_CR_SHIFT;
+		if (conv_rate >= ARRAY_SIZE(tmp007_avgs))
+			return -EINVAL;
 		*val = tmp007_avgs[conv_rate][0];
 		*val2 = tmp007_avgs[conv_rate][1];
 
-- 
2.55.0

