Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598554;
	b=a+tBszyUg/uSBLbr9CUBtDKhLhBzFeBHHj8Xd5emC1ZGUJmVtLfjZ7cq5xCKK5VwJg0E
	 WWpfbh6JTC/DOVuSqF5gVqpL4vp83Ql8muoKCuoWLytANlQmJJ4kk8WsAxWoG8ibD31kv
	 69VlX/pIreQDdS1ZJy7OqZ3Y85gvGqIG1vrYSVlf/K2PwjfyJgBWLRgAb+yGZtts9osZG
	 624NOrNBA0CggKDoNburbVA1MFpaTEtz+NOOiBiefS8vKQsOQPCq6Ye7ieChY8rKyqXPP
	 lU+g9vsXPiZgsgv/xUfO/LTsQP/n/qDl6gTjAJG+oNobuZS9Ejnc8bCgZu8t/iCDcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jc5O7xs++9kWO71skZ5EoaiRI4lmjcybcOtp2nZXZGM=;
	b=GmOoRppEDVb/XYvdNP8fUeuWdNUGcnrPlNw7XDBLXl6Dvan4NNx2SH+E8BUsDdW+AWdM
	 gzju3601/Fj4FR0PHZCwdW0xqSFbTsck9neVA5jaGdrwAwwndAfi2qLz1rUO3p1jg70CV
	 ZgOEIbDf6dnzYrzd2XQ7hI2S0I1nEa57hd2453Rg34pEx/cXk5KF4haZZBWEywFhM7ifj
	 Cir+cVTDYLqfpdT+M4C6S9m17CoYlzzJ9cqyuzmZZmwb5QOq+ziwAJBM4cVIbIYYV0Zjn
	 oxbyKi2ZP69VurNdqHG3nktRwc9Fx3hyCT5PD00c3fW+DS7TrpeSENfEFO1aWvlKNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PLr6tlgf;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03DC606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PLr6tlgf
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so451737866b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598552; x=1797203352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jc5O7xs++9kWO71skZ5EoaiRI4lmjcybcOtp2nZXZGM=;
        b=PLr6tlgfWXJH2qAod3e/Ra07TKoMWw7ioCOz7IXgPheWLjs19iOItJJslt/Fo0Gm/g
         y99WJRnMFa3iw4N4vzuDPaSSWrCk8dLrApS1Typ4EkTLifHJkG4HWsLgSsnf9XnrCDGx
         +keox2GAMsXDzLx07PLFmH2ZmAy8pohU8KiM1YrnWwF+Sa62KJ6OaY8BPehns/Ptu3+N
         HJjrdlYSwqj5oSKM9MoYK5OkR/jMFCAqqkellShT6shRchpBcQ1rG5vWzpBggSOtiqQj
         iY2s4dpwQFJn5/r8w0LMUkvqx5UG3PyUjqLlv4tmYTqOGnYbIpRJ1/ayetqtpeo3Prda
         /Log==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598552; x=1797203352;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jc5O7xs++9kWO71skZ5EoaiRI4lmjcybcOtp2nZXZGM=;
        b=0kkj9ZgSzNXsVgkN0Cuc7TevVPhOgXt1JA7aDVVJqIczjCvlDx0KkUQYNNosCOu2PK
         GMe+ZYsHOU2M6CFieBK10Me4IVvu9TjNAKVLyMv7NM3c+4tEDjcUPCL31fBvsol+vJLf
         H1BfqtPHyXYT2vfwn0Na/xuCX0IKeprknQiSdecfOSx+kUd8ToOAb0QAOK79ps/rdS0h
         GMPGUgjvCl6eV5uC7SRxk4AlJczFjzjMCw/m8qEPG1j/MIFimyuJRLxFAI9a1DbC+a2a
         2/SbT/5ijWXmRzOV0mCtB+i4FVM2bdXvhnboq6cjEpw3Jur7WlqMmipy2fTO7cQmELWz
         NKkg==
X-Forwarded-Encrypted: i=1; AL+hErEtnxzZUg8lRIjcuxVSer7DKSUruq3g7Te2aGyHB9StnoFYiSd1rCoi56hTegB9kZwzsUmmt0KLnuu6MWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ERuQxEDO/BzhofYWAXhPq8mBgnRzTh1HVu/LzPVyRLyGOteKI
	HUuNBIdOGr+baAf3RbXhe3dxXiJJMqvl/bOrO1adWnI6v2AmoGIhvZE0/eT1+F/kEQ==
X-Gm-Gg: AZFdTZfIJtOrQmmHifd/Co30LoM/73D/CVEdDwzIX2XO6NFWdh0q5GMy3awLqwtu2Mj
	Z8NjSMIKOhj4D8iEz9c60GID6d9S3c9YqUHNuPPdejatbSZxYRXsABn4nfSgcu4FIT3beYOBGOP
	JquF7F1EtLhJjAS63ALkPhvv5i+yxkXE/5ICCeR+2dM3vOSsUDinTwNACgyWqtbjs3UQCOCMFsD
	cidCAYCBR7jj7LzNO2RDVTirYAWGq1fDSEGryaIVCDMKif4w9MM/ZrvO9XNfFHYb5lZG9HA+Cfv
	pshkf/Z6z5nAgNLbviDpGF06Y1D7k9U4ROkkwxhNMG04RfFRkfzuYveEhWd7kG92NuxnRnCLQSk
	RHI3DMHDa1/pdlPVYTW4yxI7mkTLO+YxCaGwYsRFs1396+9uwEMqL1N67j1tEPYh74ErlpakzpP
	ksiiQ7Zi+pu0HoR5mrAUQ3k8WGDhFE6YeDOn64CJWLSqB6IkKJU+9d8+4NWyUprOvrl6+a6Ef1m
	9MhlQt0BZMh/0hqIhRr1A2JNKysmlMwzNKmq9HzJrvi+91/+2DqmdxiDCmHwxRhuJA1Ijv5Whl5
	Uuof+SoAjk9JtcsNYD8wiYcxoE/JBJxJ1Y+41cWuVMd9ZMv82AsSaXCvEc1Eor/KxTTj2llDcqI
	l6uiG8rAVsXQRGIPZnOrcRKP5PkYvz9xmo0bYzj3hkQ70ObXybdX5+zhEJpClB6B/+0DFF2Uojy
	sojWnp2TiC/HD+2idVE+KbYBm936oMYlZKw4oS4lfmzE7OnW3kO5SQw8Yjm17j5k79jdrQdP1GV
	TV6tkAWZrb13UOuz0S6zKWi/DMCHeiD6E4YWbYlE4rJkuwN0E6PZ2Gkwo/D7XHyaQcC/EoCdOsx
	Bp1lSuJ8M7w9Sz61xo1bvYMMIOrSn0D3aczT2RPWVj6H40V4iJUaj8EfZId4eQlD
X-Received: by 2002:a17:907:94ce:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c52626ccc15mr566668366b.49.1796598552128;
        Sun, 06 Dec 2026 15:09:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm369043966b.43.2026.12.06.15.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:09:11 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: olteanv@gmail.com
Cc: andrew@lunn.ch,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	alvin.sipraga@analog.com,
	sdf.kernel@gmail.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	f.fainelli@gmail.com,
	paweldembicki@gmail.com,
	tobias@waldekranz.com,
	daniel@makrotopia.org,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Date: Mon,  7 Dec 2026 00:09:10 +0100
Message-ID: <20261206230910.647001-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axWZAlNxFFH4Vko6@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de> <axWZAlNxFFH4Vko6@skbuf>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 06, 2026 at 07:19:57PM +0200, Vladimir Oltean wrote:
> What problem are you really trying to solve here? What made you write
> these patches?

While working with an LLM on a tag_8021q tagger for qca8k in OpenWrt,
I had it review the bridge number code that tag_8021q relies on, and
that review and the ones of v1 and v2 flagged these. I reproduced them
with dsa_loop in QEMU.

Julius
