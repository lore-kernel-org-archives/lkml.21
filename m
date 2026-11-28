Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899540;
	b=j2EHpQADHpMoV3cO8lTsdHKA8dr4tZCrJna6WzlphnWyn7l1ymMUysHSQhPAUoQ8tsqp
	 XsKaNHr2w+/6kzoYtO19KKL0V2aRHcmW5qlkawtuWxg/03AXb9DkLMGdNG9OGRHVM3jE1
	 aeU/3HcYmL7qh4RwpiG18oSXaxYyMmwmkET14rNYHS9jWwIpXOM6hXKou3zgTSJcqawFz
	 v6MnZnHa6kmdp5qMKvu16r/JwkWjTxyQh/KqUXE9TOtr7AFlLagDzpVY/oBCGSIxowrah
	 Z1tskEyCACAbOOmwmpb5/qjHscmLg5byfVjGi1PSeUmOvSBJW0561tKZABylrvpzieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899540;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:User-Agent:
	 References:In-Reply-To:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=;
	b=ip5/EXkReR12SXEncSBgt6DG/BuegcolSL22qr3xQSV6ZGxFboUlIqk5gVl0NTJJRAck
	 r0cay2dY69MvLqwP8KhmsXTg3p49A0u7j5UcMAIKhynpZEeGDnIHrCAw0SRE5BfL56wOw
	 +0Rslxo2Lvsjrp52vXUN7cbMJPyqc+v9tJSnbc1xPO57vzdFIvHK6+8o7ELZUqoJRzScE
	 F7Lnu8nwLq0WSeL6f507I6oGE/nKt2A0K0efJ6bvHH0jG3WScyYWjfLP4b/UoUq8YT7kz
	 PUZry1Jea1aCEMGJLTmNoBMj4MbPVd5ZoPzp6CH7uH68cH3HAyVexGcx+W91ay9jd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=postmarketos.org;
	spf=pass smtp.mailfrom=postmarketos.org;
	dkim=pass header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=P3Ao12PQ;
	arc=none smtp.remote-ip=91.218.175.70
Received: from mta0.migadu.com (out-70.mta0.migadu.com [91.218.175.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274C5606A324
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274C5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=postmarketos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=postmarketos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=P3Ao12PQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=;
 c=simple/simple; d=postmarketos.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795899537; v=1; x=1796504337;
 b=P3Ao12PQz57RYVd1/cr5bgQSVKj7tTu2Kjzkykfx61x1gauWe49FBUhsslQj9ObjEgVyoqAR
 /YyscpaG1du4GqYnXQ4A3mLH4vXf4GEYzrIaBMZwPo6FtgfdtGkNUhqF/AXW/S7di0lQsjx8a7l
 nzLtNOeJmA7FrInkqQqURIDfBOSEE5wV4f4ykw3/YlsMchux1NTcuJmlE0UYu9REBEmSEtTekMg
 cE/QT/eX9lWtKAY6YKD4yeH9WlvEAlXjo1pQfGLeKGb5IzxPsT1S2impQulNqUnOiDo9VrxjjC4
 PUMad6IouHaYTqvMDa0fVgEwTdsbYK6sOs0u9JpbzoB5Q==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db0d9ad53f6f7032;
	Sat, 28 Nov 2026 20:58:56 +0000
X-Mizu-Trace-ID: db0d9ad53f6f7032
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 20:58:09 +0000
From: Ferass El Hafidi <funderscore@postmarketos.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede <hansg@kernel.org>, David Heidelberg <david@ixit.cz>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Val Packett <val@packett.cool>, Hendrik Noack <hendrik-noack@gmx.de>, Ferass El Hafidi <funderscore@postmarketos.org>, Sasha Finkelstein <fnkl.kernel@gmail.com>, Jeff LaBundy <jeff@labundy.com>, linux-input@vger.kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] Input: wacom_w9000 - rely on touchscreen_parse_properties() for resolution
User-Agent: meli/0.8.13
References: <20261103044708.2461481-1-dmitry.torokhov@gmail.com> <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
In-Reply-To: <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
Message-ID: <tp8cy3.3dx4chclbanza@postmarketos.org>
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
Content-Type: text/plain; charset=utf-8; format=flowed

On Tue, 03 Nov 2026 04:47, Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:
>The input core's touchscreen_parse_properties() helper now parses the
>touchscreen-x-mm and touchscreen-y-mm properties and calculates axis
>resolution in units per millimeter automatically, including handling
>axis swapping.
>
>Rely on touchscreen_parse_properties() to configure axis resolutions and
>remove the manual property parsing and resolution assignment block in
>wacom_w9000_probe(), along with the now-unused local variable.
>
>Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
>---
> drivers/input/touchscreen/wacom_w9000.c | 10 ----------
> 1 file changed, 10 deletions(-)
>

Acked-by: Ferass El Hafidi <funderscore@postmarketos.org>

Best regards,
Ferass
