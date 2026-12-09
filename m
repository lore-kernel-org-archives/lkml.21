Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802847;
	b=sO4lgOy0+RhnZqDrZR/UQfu9bDOjbGe4XvRSBRiZm5hiAmgJDxnHCiAwoWYJHMmD9B+B
	 NrlsnAJJa4sMvcQabDkd+xKI2XCp1ScNcEBspoSsHuvFdHUlb5GKnq4N7mOSXpCyyd9q7
	 vHMGZSwya8JlKjaZ0UtoLEm9YS5IPLKTwjZGY3c/y/4YJhX+aMKu589s96/fq4281Ow7W
	 VL94kYR3KhcEqm+xMa0fv26UgB3htOItBZA+r2qODd02M48G0q6kyKd7c1zPmPcDvcEKd
	 TSAZ6bMmDxdW2GL3EBagd1OII5FBE5lsOAV/nRPOv+0Fs7CXmtd++JcyWhjb/Ox4eYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
	b=Ww4KOD0/j12CH/HA9k4/GsXI0032IwiTkEIO/hHNfrhg7hiMQMEFO5Ww29lyjNd2u/UC
	 eqyuYO1l+2ZitQClGq+Y0GGczCvtZ002wqW2sB8gIvVyMt4Ng+HIo++8LjHm8tcg1FKe0
	 Qg62lUIEBTVM31DGWpsu9x35a/gaaEAxjIIC5w5w5PJ0bPOBB5JKg2EdMVH42Mk7ESuBa
	 kZaZCqEGo2GS6JMVUYO+ErUlL/kILuYFkY7e9V7P7S6FmEVGJYQMY1QuxR9ae6ahkcKnG
	 xaj6nv91hXM4BmItWOnSmCdI5z2rEbacQU66+7VLkFtEtK1mL6LbBfDBrWn6MU+GjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMiensC1;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20613606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMiensC1
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so978551eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802846; x=1797407646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=NMiensC11KjhbD4TmGx/Ixgp/d44aMM8Lc8uDWc2J6zBloNEyxxWqhmg8w+us387Bn
         7cm1EzO0awNVkxQFvCFZYUvboulFL0Kt2s0P0ROyU+iU4AKTkYmqKtvrmR8zmaOXz3Ui
         8IQXD84eHCnAUB8dZFblE8WyXOxiqR6B4GboRJXTIRCdJSlPd/Gqc+p9Ta5gYfVeY21c
         IN1T/q06WXR87cPaE+RDdy3U0QCRCgqPI3oZF9Ub/jdUM6yjL31aca49py3283VrHktV
         N2RsqaLLrVwhuMr7GRoHQtZMVVeDCO82B/Ngt06bDGHzBby2cRpPwb/YMWbX2lKwX3cA
         wV5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802846; x=1797407646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=smIWdFNqvAFgmJOUvZOe7yPi7juAhE0JTGFBjlWOLwdezHeuFEDxxLxX1Nb7HhAZI0
         2ibkq45JfMbiBh4ILZcdkC4ZZVj/g2m5ijqWi+Uk+XQpCI+DvtC+L8QI+ALgcxjRo98m
         F/lv6zW8oOYgOIE9rCJ7AKoFDo52AA/0arPbFZ8KFWMPnHZ1JxJmVp1J7e6AmjSi1DqX
         qEEuArIlMStMy3e6XTP4Gr0QfKp+0n7KpSL5JlGBtOgp+k/vESBewiOx3sfB4DkS7hwo
         emgPDDwAPfv112jhmFw8jwRqM9k4A0HRLITEHVR0ucL8aigj+SiDUhZMjNggvb2tX4hg
         GrnA==
X-Forwarded-Encrypted: i=1; AL+hErGjNvyvuWVFvAGXCHiG1FcE1TuuiUmCkeby52NzHdxQRiW7StuJDDIH/2hhEtYxB3gDcbYNTpwuIgru2Ao=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fwApc4ZzQGn34SFzo8IxnZb40KW6Oc59gLa6Optxt+6g3OsYP
	Ae9Bbba2WbzA2n9FWFEHTDVWCrpi1wpG+C72zNWfTrU84doYBnHF9rVk/gOpzZsg
X-Gm-Gg: AZFdTZd655AzKHAa0cpD89Wiq7HYfheiCzBkVj6oywUl3TfUSSu/JTcZ4Q1oZ2kYtGe
	zexCguZWrOzHieBhySQO4K3mGXfwpwTnyAG6dB4IVvze1H+CHX/wwYYqEDmFG5xnwZSAjHSpV7e
	Yn82YzUOcgNeWcQ3YPHVg/USGFKKnxYKJDL0lL/znE1OwBaqxc4mGkk8zkG2RkB73RnQSfLEY5N
	KTQrZTVX2w7JbbpLeNQ3KtExKiscEMX1w9Uk4p2R86LTR9pa8Nv7HBdmfELQCFwKPEZ67tkTSvD
	6sZHO3YNWeUmZP8uYWixruASAQOzVRh8PO1nSA9zXbI9BDI4hxGXwGSOT6Dzpmlf3yuoLOhm4tr
	Q+FzXQpo2HrELM2nC1H8+xdd55SmfkirH0zQGaselOKUk4B1moVuviqt+LmuYQMmuEJ2f+9ybV3
	ENvbN04olx0JCIGw/lm0jdGxgKOyvV5R/oWFxm99jhAKZOrKPedlcnGbNFiBsOWr8dpQZRPn64j
	t13+qkUPO8mbxTPlevraKdTEUms2eJmcaAFH6Xv2jbqpUMsnrLZ13GMvX+7PXxmIdpSPyiKiVkr
	1kp/ujoK6YF2CHwSsHvMeYl1VfIOVcFdbEZRQFy28zwjSGlod8x3GbQOQe5daiQWkEQHoY6Y2O8
	=
X-Received: by 2002:a05:7022:3f0e:b0:1b5:f27a:da42 with SMTP id a92af1059eb24-1b5fe8350a3mr1705447c88.14.1796802846222;
        Tue, 08 Dec 2026 23:54:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm5136082c88.9.2026.12.08.23.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:54:05 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Wed,  9 Dec 2026 07:53:44 +0000
Message-ID: <20261209075347.1336619-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-2-weihong.guan@gmail.com> <c649bd74-06eb-43bf-a704-1d5f23bd3bee@kernel.org> <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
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

On 09/12/2026 07:55, Krzysztof Kozlowski wrote:
> On 09/12/2026 07:54, Krzysztof Kozlowski wrote:
>> Please drop the tag, this did not happen. In the future, please add only
>> applicable tags.
>
> And to clarify - this was completely fake stuff:
> https://lore.kernel.org/all/20260804083856.11447-1-vlad@zlab.su/

Sorry, my mistake: I carried it over from v3 without checking it. It
will be gone in v5.

Thanks,
Weihong
