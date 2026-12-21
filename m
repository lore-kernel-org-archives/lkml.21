Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893468;
	b=TRCRNvvS+kxwDofPxUm+9qCZlmU5P48kzwJiOl7zg1yWQbgIBGbajrjmj3cGZL59D9ZM
	 uEolt/rwzMmVS+P6ikXEs1vyM1LVHCuoE/TTVYsH2+Hoy+sXcG4HBqMh8koSgFvWUdXOy
	 tuKYHXEoT1W7RwJkISoagr5GFf/Q92Ds4W5QIGJLn8etSAsIEPAwwTbTv9Bf55y4sytxG
	 Fp67jXr+52R0admlAyKy/V9IEKJuBDiAXZ9Hpyk9Hjpp0lBNIWsSdCrTAOLRGzrat4Awl
	 nE8o7QLx4Na/lmiJNax0+voYcGq4RArVqzIUVNp7Zkj2OHUZ30drpRUt0UUDmB9Z9IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
	b=WGYeP2b7wDn3TvFqZqiaBSdroXTzqAHKinmUBQ6LW6KdIHnAlJrpeORrz2l3ZUx8C5zV
	 vRRqLWwdd1SU0SFJdrRr1ORBVjHrgm5q1IgR7pYl0Ng7gK8+bFWCH5FA2peraQSUTE6Yf
	 BybCpOguixrO80I/EPEgCGzTsuTPZ/b1Wwh6owFKxcj5P2mF6lrBB9gf64lnKzDRh9AKs
	 hZmRE7iNfTpSM8I5gTAw1TogPQDNtcP1s9yZwbqtttndkMlGP8HQuTelwQExs9TNTfvXz
	 LJX57uPEDA4tvHuKWL1JtejhStK2vGtC3grJUEAnXLEcTbLiOpQc6Vk6WXEsO3AfJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Xu1bQY5I;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A650606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A650606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Xu1bQY5I
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso55751f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893466; x=1798498266; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=Xu1bQY5I+Lv0sDV8gsisprxyLMvSCSyTnOWYtXJc6rPhvAjmz8PBoWt1ZqdJYfDDzn
         y7IaMchZfEw1w2GS936wAb5KtsHI9ddOy1K/8QJIBglpVbdWFX1r9Pjt92bcTvGh6TXT
         iT9AQIKvRJPSgQwYSKIYWqu7OTdcGxv6jHqjklfby21MmdFLjw9J70oKMpQX+/wvgIpo
         5tgWZfhwGsiNkDZbuKFLY19/CeSqm07a02vT9aqLl6I6ggSWAYpSc6ptmROfExo7EIVP
         UuufDpJNa56XubqUzLbGInEJR5B3KCw2Z5PJqpTlrgxvGxgucMWxcmy5RSxvEh7JMXIB
         xg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893466; x=1798498266;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=AHoNBPQAxlDWAWJe/0BHngGOD4o2lHTt3zWOgEhw5hwIhBrlFuf/g5kBr9ajFXE8vn
         HzsnYzQWwe8orUH67EykjHAjycz1sLIGZ+rPr0oQt6G3fpBgFruV4fIv1QxnMoEffoxk
         kKRaUL1R3bJ5RmoSz7Y7xhT6j0mPX9wTfBlymdOBfF1ASHBmcPjPicZ3HXBv+XvR8yoU
         RZNz9aC3REwwgfPizYcovgZpfmZTKK7Jha5NqdCQ6rKLcFHfVcBDWO8A5Md8GO2lCYDI
         lsc5ymYtc6a48taXxUDYInfAwkA4zUxlZiDsFydUU6bt198UkuibsKll4sAeMnmYaR3g
         fbYA==
X-Forwarded-Encrypted: i=1; AL+hErHxA4HYjoZkMNroVZSdwxZPJevulh+Vr/yk0A09l9OR9YHla0TBaAV9v4ZbIvafeTIrh+6LnjfEKW3p02U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP5XkI6VkWgezQWBxb08fwzv4GBO96aaPCRLANpxzmI9O5X60h
	aqLhZBNCs8IwZ4WSAr04lYgP1lJwQP0I8v0B3AK7n55vhjMus/C75qIRtQTbQYTBqn8=
X-Gm-Gg: AZFdTZdFduJ3BhDQvfyhEzHLtw8uXiWRleWUUELf43EaNHtHN2cU/3NBOGRcJ34CSNZ
	nhHXWh24HJs4+kAClPfsYvS5eFPxGfemMKEEIwLJFKh3L3UVyYZ68BDqP4WK8NGyr2MMhb4r0Ko
	ldiNROSs984CGzEoXkALy6511K5zdm6M6F7AbjFbCbtoM+TxZVZUHhCllcsQuQv8or+OSo1/Vtc
	fULL3jbS6pyx/2CffcdIdxQSWbvf37EvBo2r7nzrQnXUOPTLvK29gcXeBmrh83XO0avz4O+TcaF
	2RLXXk6nLIzCgEk9604Tu/6BSndybxO8zFll33kxVtwuRDG7xh1W6KkGDoEVpkYBosfoRs/oyWA
	30OWssxiGaOeqdpRW8JgcU3kWjLL838rhhzhz4g5nRShICWB89AtoJwdDX47ggm0BhkVsxMohtX
	GV0abEj9CQu/QNuX4W7IEUgw/CJ2KzfVOmqApwCGKZvgxCk7k0Z3+oXB0Q+7QOG1JzCitMqwQvE
	GULsh3UQ1mxCq3lYkRlvhv1SVzGKBXxb3VHXxwb0JZqLyWHg1v7n0tQJ1U3zvHRFnRFPbDAop5z
	V5N3zvNmihr+dnnAUGwdDzdUsdLbjeoZj91DPueXIOUbm4ALSqyl1LdouvOqaj1weR00YYFrLB9
	QMh0tNnPcCRJXtLM=
X-Received: by 2002:a05:6000:41c4:b0:4ed:781b:658a with SMTP id ffacd0b85a97d-4effbcc016amr238675f8f.17.1797893466177;
        Mon, 21 Dec 2026 14:51:06 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] ARM: dts: aspeed: jncrp: Enable video engine and
 USB virtual hub
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.3190608037502649634.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=320;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=39SU0qHRdhW0h/lFf0PWn6EdDeOGJcYR39SE98p/hB8=;
 b=RZAaGBcw61ikmVCgdjsKkHNQwNdZQ4ABMX8ExUzlliV4jVUeu8JzRWrijxCtBoYT1EI+wr2hA
 77rZEOHG78uBZLMIogIexYumxzhz6C2fVVORDCeyq8rKjXeFVbOlcT4
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=

On Mon, 21 Dec 2026 23:09:27 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Reserve 32 MiB of CMA memory for the video engine and enable the video
> engine and the USB virtual hub, used for KVM over IP.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>
