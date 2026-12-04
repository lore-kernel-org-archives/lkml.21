Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425186;
	b=FJlE1b+QCkmE/mRv5lzQsFwsTSV5Yn4sxc5uPUoEOzOQHWd6UpyhK3qT6vHQBuknvP6E
	 2ZI83y8IrZgZVm7UMMjHCrOjfOcCJKzuMek3woKplQe1+KkEWtMPYVXFtdAS3EUCAuj49
	 LJSurN78xtTcXu7mtQC58KF+yhMxakmeARShc93yf7tZYCTpqYdkh/vtHBCILIEd4hXyX
	 PjKThb06TmKgkDfFO3tLByBQAByFfMethd0qMfO3Upq8dKwPVa4VMnS2HwFmX0CHKzVzt
	 hMbqazk+bDBqb7qdcPU6KxH1ZPAWhlJK8BlZxewbYJtXgEjYOcIbS1vQzyTItxQ0Vow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
	b=SJ0SgsjaAo0XD1DBWWicGcxCO79XqS4PeibfD5J/nyp/b/yyfC3bgycYORTolt62gzqS
	 QLrs9lrqk8GZ+78wxykYmLuBf+6hkwRm0TLolr6EQkNnoV+80/BTtyX22vpnzBMmfLKdY
	 bgLu8PMV3N+H1aQ38VQxkCzvxwLu2ICrgQn0SqIQFpmbXjAyZLvfhuyn3MW/Rhn/ZLfYD
	 zNusDz30Zs5xxQB6BDZ8fJ6lmbYxCPD+Kh9cjp+eboIBMgM27rcO9SRL9AFJPknz9POcI
	 2ualot0ljKXaxSLoojnkshqQz7hFiQDoP84vBpLllwCiIyZaAwm3ISKm2TUJLh+m2qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F220E606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F220E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so1349060e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425184; x=1797029984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=Kw9klONeT8C3Plw9kmaHGPrto1Nd9XfC8FCeY4nSksO+1nOLt2b8peTTopeFcoSOJ1
         4luVyyvZqtml5Ex3KoskUmSkc1eZ6TQg3tAwOCDTm9snm33xavYrh+vMs9m7KAyafVQC
         GIMyrV+URMJCZN3SKtZ9t8yUmlWzA3DMWhmwI9MAHuKDZi/rWNTKja+AR9KsYwDpW/e9
         o8T42lxWefPoWGylb6bIkensnltNL7xJk+RENBSplf6fUiyQGEN5hcBUtXjvqfdoqf17
         wW7Bh2I2NCaa1vm2YHsx2YoscbsyvnfXU+zvSgaC4oxuVZ/OifsKMXRX3nysFtD4HZaH
         0q6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425184; x=1797029984;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=ltSaywtClo+ZMEBN0yzZguuUr8sGD9+JyQiGSYTqBGA60KWqooyJPZchfy6rkD/2me
         g06AVcRSP1vJ5S6N6dZS6Psd4vLLjjbJJ+6Y6k1Md5Ox5yRnFgitPa5qnLzb2BSMH/Wv
         vYKOkEF7M+hcGg5KJzbnG34rSGR440dpZkUOjdUQV0rqKIvpyphMp/rv1K6XMTXqYd2r
         IXk9WfklyfMwXEIzkXlH+ZZR+vXiuE0GgSnP64xcBVAqmZs/dlanFsCZaBCiKgQJLmFx
         Jo94zRiIJI6+GCffv6BpZPAg7LoO/C6Ulc1juQrzq2+kzSK398qK9W352sndwQmPIMpq
         yafQ==
X-Forwarded-Encrypted: i=1; AL+hErG5MQGhs55ZQg+nWw8Dtui99RGVPAv1gxWBIr+GzhxDJaLbE1NmioD0x2zzSigz9ic5Jo+OXYWmRTDpo+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEywBtWnMqTuNEp1nhCU+IVKlcyCrM5ty8ix+l1SiffYyzcDgj7
	ZTwPSOZ0FnBTScLdC0kif76XV/gdSDEx/RiaQgRFR2Kbokq/hT76CusE
X-Gm-Gg: AZFdTZfSHe/+az3ettSQHScuT3O7VMdOBYIzD6ChZtxKfgopWIH0bA2xDKaqydAIuDp
	mt2T932lGGjpOJ+4PPV1/d03k3lfX4Uzjy/0DE2IZ2FqgpjVQd+AxLLINoE13HRIhUAhUXUBfSk
	BJQk8nbz1L+pwWRCJpHMthM499G77KisZU//p5C5zHtVq6SPiKXWHieCRgBHXeNWGPuxKUPCh2q
	A8IduUqdCrOJcCcHEO5MxSzrzTCTbGNJRMZQ+nGB5lvAClmHzvKePZ6caOSxdFvE+HgCJheDRwC
	N8VtT9k10SplC4W7TFrr9OdsDonKSL66VYQrmmCWlJVBaplUmcJozBa/jAHWegstBhhb/jiajWE
	0jSvWdDVqdSQCUNeG4ZrMEgss0p4QjmOHblScm3/u/7RTaKf255IpfcBv+0YDcqNCn//SlWr/mb
	3J0zwyWZcfjscWmamXz+edewoxSCqEXUpcGDAeIde7QDBKq4c1w7I+3W/Wm9LJ++d6PmDMJQukd
	d+yqhdL75CBE92nHf1jTy1jjHh7+sRN7JEOpCGCuFw81/x2dkduwzGlw8WAfmN+uiilMIoSRm8p
	viWoxrTKEYvyU7oe2l7JTz0MO+jbSX+uYDKgtZOyvPmXlyeURgGPuJ740vCtPiq0dFnziwIU2hD
	VVSLJcngJA9d74eC/q7kgkoOPzYz/3c+R58mW5fcwFlOOYqXHCCOOJtYpLQOYe3RWwEGGpFPkUo
	EdzhjPsyvyow4U+vvqpeADFeYBHSDCjvQ=
X-Received: by 2002:a05:6512:3402:b0:5c1:ace3:1297 with SMTP id 2adb3069b0e04-5c386186ff9mr943594e87.30.1796425184010;
        Fri, 04 Dec 2026 14:59:44 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:43 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm660: Add the charger state change interrupt
Date: Sat,  5 Dec 2026 00:59:26 +0200
Message-ID: <20261204225926.630082-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, Oct 03, 2026 at 04:45:23PM -0300, Fabricio Akio wrote:
> Describe the charger's chg-state-change interrupt, as the vendor device
> tree does.

Tested together with 2/4 on a Xiaomi Mi 9 SE (SDM712, PM660): the
interrupt is requested and fires on charging state changes.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
