Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893467;
	b=guOb8CXJI3XzCpbgIHIqqenn0YqVge93A+cBIGEWMXqSOtB2z/9H/iSHdVrR3h9nKrPr
	 p0JadfSCuqmzxBD82XlPnChEMq56OdDhXClOj6+rOQbSxpwpPVfjaWVOQmjM7HQc/To2i
	 rfhYqjuSkBjXSijs6L0bpE1f7F3ng3WJIBUxBWovaUJIvIwI8VVtupYlTEU6cZD0RMb+N
	 emfhLrmSW+yFgQ+1y/5XkBdw8NOmuq3Meqd2HXUI+Vnzg/QDDZ33Z1vGWDSPvmym8/Mz6
	 PeaeHvcs8eDyikp6aAcmTgaOHP2pcJ/4CjUXPK30Y9REzFx3RUGZM0KTjEYGdG4j9/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
	b=v2ZKnTLYU9GHvtrp4j0+TG4pdV0L3pWwHIpzsS98WSkqMjjheqTcWqWU31Z+bzHqkyua
	 oC6Be1OdDicqsH8paW/LYKogkMNiFbXQqJhUioVyw03Z7nXHZD7EdrrMu6kt6jXZCPK3h
	 XvjOaiwgerQDL9Rv5NuhzzAVjmsHBqkS5NJI5h/FtumZLQ6dr6ClBl4029+KFpq9kO6s5
	 dakbQaCdOJBrhCr1x9y65IZKf8HRfNleKSB1WwroE90aLyHQ7CNEogEDYCZKjRH4W0js2
	 QskcWotn2qGxadVTddHnJdrN+H5EqxFZKkMOF71p5EXZp/9BxB+kkb+Djs13PIZJ/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=FtnUzviu;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5102606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5102606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=FtnUzviu
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efb90d8790so79595f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893465; x=1798498265; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=FtnUzviuOOLfN89SPqyOVJfnZaTjlzl3GbJtJ+OIblv/aLJOoJI2YC/+YQ47d5s08x
         TOZ4M88Rrw4LhG8YfM56MYxbhqbGhUQ6AYtwTCc76ICfd5bY11Oqm3bNmhNG0Y3NE8fS
         /Q8ZvbOsxPFFG2xGwmOl+IdXaZU0i46UeG8OVQ1EZ/YUtrNoC4CF4mBxrvEGHvSQs87e
         /8JI28J8/l3XZ/yFSffK7BtJQpnaVqELRVDN01iL5HeOX5jcb+XN/F8k8QQbJt7Y61La
         tYVOML8aS4IARq4y+iICjTcQZ2HJi3OcIaSe6/cAGFxSYKVkpEWztEXVFQDQYNA0h0cC
         8XtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893465; x=1798498265;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=BIu0xoTxU8VZaFnK3mxveeXxvobuTVkUjETYTTeTedvozvD5GRP/f/B5nlu5wth7+L
         NShegfkdVbZSBnhWjsZkYYx75Zz7XhaZAUxMXiF2nqBqgvNvGHDllOV+QyFaDdOKpp1g
         XUlpiNKz4k1BTSGbj3thtwNEWa90sVaiNTd2FBw+jQpD8iN9zFrAt/ekyPmLjAsfdNXt
         bVadEe5pnLGeb9F7GDf7g9efvjESkfX1+MidwP3gRI88C7MpD5Ut76HbnII/gPfG83tO
         2RNCjSZ2l/1VlSN3KDBcNchNVp0MmI24+XuMOKxVrhleNeGt4ZA0vxg7IdDXLbXyVh2Z
         WUvw==
X-Forwarded-Encrypted: i=1; AL+hErEaJr7TsE+vG2Jxq9+s0ndhGPyx4uzDEZ57CdsREH1BhTry75mzJM5DxewZROV9UV31/lOCmflrrbR9csE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYuqYdjLuzoaSe8dX4LTxW+OFGnTlWXnHtdnNDUU67EtA8A3z6
	iybQJBgiQbhgjAXW5QepJ75tI+1HZ0EEEkSe8+ruCs0pIc3TTIO4nHC9NAjg7244Q60=
X-Gm-Gg: AZFdTZewPRGnOvMEjtyhgwMdcOsz4UTPxe5r3slKQJgMTJwZRaP9PBgrZL/d4Yt5sRW
	bZ0vqbcdJL7PcWYh9pFWZYSIDvsgc9UTMiHV5T0s6Iz45sj5+5Dyqgilhec97aRQccpsevBlxEc
	o4n9R9Uwa9vjrhfpu3Y8U5S5274uCIpZp2M4kzJSd9Y4OBk9/nQ6ngAk3oV/j90uGcC8FgPHU08
	T70oyu63In9+iKMIEe4vIX3wvWVDmu8+C2MIUGN3y36jBJIVqogXAuH8/7I86+aT4mZouoIH329
	i0HJm9QKtW7z+YHXC3wKWlAFqy4bh1S7nV8padYUkiKWqrrYBn9FAmhGNXM7Xk4UDUeDGgEL8Px
	301tP7iAOP2+KFhxcMJxq3fWXg2AP/wv0F5KO//XSxzZOKv1SWnpBF4lzWgnvW18Ao92N/hGTR3
	+GTMqrlJncNQlDFf71G/LpUbr2gXf4iONapnzrvB+v3LPftMh9bYezS58gXXnJuopHGBK1Kh8NL
	YYpclKD0aMlvRA+fGCvbrYZgMUdy9vZn+yQKBgqrJOJdZ3HFtOOpTbjzm+qTyPB1XTYMEZ0wzPp
	XmamCdZ7h52NumzDo2x2BjYk3lIkpkVl6nX1CjLqfjKsflhDlpTHy3zQLrA8jSG8R8mg
X-Received: by 2002:a05:6000:310d:b0:4ef:9836:2795 with SMTP id ffacd0b85a97d-4f008068964mr199398f8f.14.1797893465021;
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:04 -0800 (PST)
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
Subject: Re: [PATCH 1/3] ARM: dts: aspeed: jncrp: Add front panel LEDs
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.6516785981573255544.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=305;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=CcgQ198ITU1FIduUMVREt0VEQATyfuXOa9T+HCJxtH0=;
 b=oPY5pr0LYXo/sf6HYmmkgl+uJzonOId4ePDNw8dysxAzmDIYYA8Yt+rsEHAi4UfwRUmBdQ6pR
 z4k5aWqB0DmAfpDe2iCvvipddb7WTplAm3S5nby1iXFOGQFgspqtGaM
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=

On Mon, 21 Dec 2026 23:09:26 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Describe the identify and the green and amber status LEDs on the front
> panel, driven by active-low BMC GPIOs.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>
