Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351054;
	b=NeMS/ux5mZGgLV37exHtQIi40vD+8rfZVc/XpJ8nX8/+y7+jhhiv7uDy5eusAqkabyab
	 lGD4EiD7kDfM+FwwIFnD3olntsReWfagY+DzHqSuPM4OP9My6Ermss73L++yy7FfzBCEI
	 KTKfqNnpCDAN/Bcv2NQOq+/DtyxJQTYu7X47VE9NK7XJUiH6zj3/Nk/gj7zLhy5T9O6kT
	 mr4B74SQqlTOWfY4W/TuON9ApGu/AIc+mHSmOdSltSSbcZ/QpzF4fhUoPYLByd7EPmNgJ
	 LtzpeV0PQd/mH+kPYm1nRHcbGXSMcNwlXRNVKtpfMjzFMCCSIkgdKtkYepu+DfWm3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
	b=V0qMPz5VACF7+qCvphbir5CLQaf9RCYze5wfw0XVhve3OxHbr6VuI2Dv1hO0RZGX3Ym4
	 licVu8dvkn8rlUUmXUnxn0KsU85b9io9T4kmkgnx+mQHywyS4udyY7nB88oyzJ+pspCMQ
	 CFPkGQNYGoyENNK+1XSwk67IVx1TQD97oXcRzGmwgDoQiY1gXv3XsZNd5b5gF99QUT8rT
	 Y+MAqmVt7Nene/7kdoRA1eQjhrgtR1JS4DBSg0HYU+LX/8amK4Xh0SidEcnh/RJmeGsV+
	 aiwp38QC9aQJY7Wr7YwtWKEiz1oWTE1rRJwOsr9v3qKqzO/fM95g3b/rpS7/Z8sdzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lChw8/ZV";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEAE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lChw8/ZV
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so2105975c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351054; x=1797955854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=lChw8/ZV0nH51e2XcF/YUjbkkEUYrssib5FXB7KF+sIQpWIQKL6S3UhV/tRKFCgL1p
         O6XdpdSFE0NW+3XbVQcJBcynx8b4LXw+X77kFE7AAt0qsz/bJ8/ScNVCcwqPCDIaqDAx
         XU/WIZlC4H1kY7ElbhXnJRRDNVfqgRHxWrqwX7SP3yTbhYsiyr3MlqxfMaW7NMrnrczb
         o+o2hJofi6Fidk/es/SfQOydf64sMNWTq0fz3aFrzNRwkca+Eug/zKeslvmXs7T6wo8l
         4DtbvjwietOxxUH+TG+unyC5d0ECuABiugtMybKVSLfil1HeZ+kXBfIsAQElO3AZJ3zn
         jdRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351054; x=1797955854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=TnwauzuERQnqTAq3WrKBsVVHAlTMHFqPr1J6xrQYka3nEEazb1kNrSNmDlLuFPAQ9O
         dXsaLIBlNiCvOF1xhsyS8FSeWCqUzBTdSy3Mc4HNqvadsMF6c4iwPDq9/jZQrCB2q5vY
         HjmkYfM3BRiEaOPUu1IITcnuDyOF5v/8k8aRCT+MRCRz93b7Dk05RWea769t7CjpWaye
         07NQO9RsY1m+PiBGqL3v4rOxVzWLeaTTdGjQICtw+vC/NuIHjTKbicjqmovOYZbwdDas
         szcntKzxGYmocGKWCLh9tsKmavgT6pfyy0NgqpkvMGxqV6wRdYml+/1UakbTmZfNOC+Q
         gqXw==
X-Forwarded-Encrypted: i=1; AL+hErG37ZV3rwBRq1CQfWj3Ls9I06Tnqb8MSlRmoU28EVunQSUvg/LMki77BCvAWW3gvrTDfqIxHD72YgaU49k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdzG3oGzHUXWHYG6P9GE93HST6brQyowpzj/JXhE7uD4v3A12y
	Q7uiLWWtUdXaXUoNf4qvDlFfUsn6DDDhhXcUPssVujl5APS3QEqqw/O2
X-Gm-Gg: AZFdTZcne51n6cZwnb7L7/ic20dRVyStxwO7dnU9632yZTBj2uv1JzMp47/YuWvYtH5
	Y3CAMKvdnfyaVNk89ldTSJcEw3MQFzZzPKN7dppElnsEcZLXNs7DUgaGyR5ev/oLD11VmTE2C1X
	wd9FfV0JRkJiLzoNqcpWwIUJ1airg0/q9OR4tTEV50ZxqFsvMkxVsmDw4lY2sxsNVAMwq99yMRY
	v8PCpG9KAHY0n4oN7/ND8ka6KuPRW4C4OlA0d69e8/RK5/PCfS1gJy1NzqRtYpjXqJj6o0e08g4
	xYUpvifMf/IYd6sK3W8CKCQWIUK1q/eRkLMlOWOaxcPzA/pUy1CpdncJlb05MjiqqLB7V/zZAqA
	mVu26lVLlZfEz7dqXS7H3L4aeHxqmKaLZIgc1tyMiPbRTgST9+a6Hv2TRZuRcXzbBP1KUcQFKy8
	TC0fRsB/tcslr6r/qRUL7ulA95Ye3e4qqGqAd+vtuKOy5UuSbwPh2WRzSsd7aVZb3N/Tc4ilvtW
	jBfAC11zvN9AuYvLaEcWXIyzS7UAsizRyeOPKzLHKZuhkUxMXR3AbooyLxULPCNlDFdOeCHdIvd
	YhHpGjT2cWjv2RWSb8ybWFKGt3rKJMekudm++z7YOhikOg7E5QPygRnsYBMfVMrR+b8NkHdTnUw
	=
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr3179090eec.31.1797351053506;
        Tue, 15 Dec 2026 08:10:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:41 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 16:10:17 +0000
Message-ID: <20261215161023.2055073-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-6-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com>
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

Hi Jun,

One thing from the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators
node, OTG never used): with nothing in Linux writing the OTG registers,
microvolts reads 1280000. OTG_VOLT (0x06) is 0x0000 and ChargeOption3
(0x34) is 0x0030, so the range bit is clear, and the getter returns the
high-range offset plus zero steps.

1.28 V is below both of the SC8886's ranges (minimums 3.00 V low,
4.28 V high). With "ti,bq25703a" the same register (0x0000) reads as
4.48 V, the bq25703a minimum. What does the datasheet say the output
is for OTG_VOLT values below the selected range's minimum? If it
clamps, the getter could report that; if not, probe may want to program
a valid value. I haven't enabled OTG to measure it. Here it only shows
in sysfs: no consumer, no constraints.

Nothing else to report on this patch: the regulator registers and
stays disabled.

Thanks,
Weihong
