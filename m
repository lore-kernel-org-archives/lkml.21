Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570327;
	b=Fqz8/K60MP/kA1sjKYFyu7N1vDmiE+nlehp1grijAdtifcef/UuUHfbGFlg1J6UO742g
	 /nu/I0qRgVl4NKyaquX3/Ao2rNDYnHhdOzp6E0vnO/U5LkFLxoPIPvLYxk8ZEgSWhPDOV
	 BRN4P+93dWLqvwHD/EH7Aq8jsQIv2w8nVBKAyggqxYf5dOAEQAzxPZvngTgrrgbs5Fnk3
	 +WnpnGnOG0kg56lRgSWcM4gAPLymumMjJWo6UDUnEHdwGXStkGW+lKy2b/c0RpzKUudGZ
	 qo/u3EIcIqWVKEpy34o9hywIYnTpp2GUgRD4UyJbk4qlI5A3CnbLn0hwKwtFW1O9IKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3IuzAjin7A1Ik3eOIM6cTAS5sUNPN6eFVlSxNc0PY2o=;
	b=06Y/wpjxO3YT+TikX9PZKoo2U0Djtqy2r0oIWWMZ750kTizkGNe5Ym8xIzXhoEVySWUV
	 oWwgDKITIozYNr4ONHY6IwKZWn2Yzo59JuirlXnc2+YKw8iCi4kKR1eP5ILUXHp+EBr9J
	 6hpFCpnldsIcjWFtoM99Z6XhDfmVyz/9Vo7Z+GaaRv8tSPDHw26zBsMVj4llK4dqlMJw0
	 82o/7gqhUVCCfard4+nuoatmztKSQFXBycmJHmbXzPZUHOp77RqWd1kmU7xHtdnB1Gy4e
	 p17XuHxwSJVJUAhwV3+8omUBzltpmPSX4JLzR+dYVHHOwhZuv7InTRNNj+X5RI85K5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e72RWkpB;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22783606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22783606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e72RWkpB
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681f81f3580so4692617d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798570326; x=1799175126; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IuzAjin7A1Ik3eOIM6cTAS5sUNPN6eFVlSxNc0PY2o=;
        b=e72RWkpB/36ncYjdP41DNrg6fgbZ8x9B+YDNNOjiPI7oA5jXh99oU4BMkC0zqnARlO
         wP5lYesTte7GZ0rOAO+BECCMjx8xbVzYvElraAuQm6+Z6V2S7cqvV53ACam1Fu4LUIuY
         xvCkfjR3czn/XfTJoksUdyoeANreUAGvRwaLIkn9hsYfUNQmAV7i5XsEvA82Y7rcqxnS
         Dk7vrgVCMNUJjz/kXDO5Gn6NwHS03v3p3NJWYWg3ha7rFje8Hte5vV4pGr36ygMeDfcS
         zEpx8BAaN9nD3omjOUF+uDaz/Xljw62X5oaxcnPhrLlz7QwmO+zRDiBNVwYIajwTsb5/
         sbQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570326; x=1799175126;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3IuzAjin7A1Ik3eOIM6cTAS5sUNPN6eFVlSxNc0PY2o=;
        b=TonTgzL12U8Akm4X4+O5D3wD44ysBpiID4rji8yIr7MEeiYQU011KBF/C0qyJsQWCN
         CgC/Lb2Jb4jmp7syaQ38raFVZ5UJ5mD/MUz9WP5ja1Yran4nNEvluDDQp1K8tOiUl+LH
         nS/0Zm3NlsXzJat8HbCGkvbK7Yw4FdSRf0r/Q2YWsG1rB1IBgBhHab1tcYbtKBPtR9n/
         y8WQhHygCrVes1F4mcerlQNqApLTrIjIHHB2S9jvJWytJFmg2YRqowZOakUfkogKSarG
         S9jgTiDiBO+NdELrsRZWXY7Scl3mc3bMMj3lb3e8uoaiP2Vu6TZuQx8e0wBCX2oNu1Il
         SU9A==
X-Forwarded-Encrypted: i=1; AL+hErEARCf7UIc/oZDVe2kQienZQ5EOAY2d/fjOZ0NL0PltAmi7GwToZ3rYDZWEbhSWXuX+itMrCQldDutvxhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5d++jsYJa3187VmuUp9p3aoC9RdwNniKO1xH7gTuoAt4bYoQl
	nT6DdB8dYZNMWzrmelF4evOOr1SJJI4JZePcN6RcWDy9LNYsqg7Rksu9k3xIZ8oFwus=
X-Gm-Gg: AZFdTZfp/zx/y5Izx5gBxIOQ/vnhJjeRLZG5psXHSjtKVlffHStTLIJndBxbtaaJQ9I
	DJYydyUNzP3ANTSl8nM1MMfLJA1pgsp98gOBjIBupqIFMS/p5ja+LGT90ffgwa83K6lAS5cTmRB
	nk0PU3PeUu0MMHFCK2th9fQ1uLTx83PmCn1GsLFbtJcuCSivCQfoGxsyLzovfZTYVkGGgHvBWiY
	eN/YzYk9umz2Ut0unZBgiDuaD/WdKuW2Pg25Qoibk1NmCZdsa2jD7OnPLWKbac35rAZsJ0FrToq
	v9gBRna4NGuq276/TSFJhZwWVSeqSJgZ+uvdAg151Vpsewi/Ts9CC4qLMN/f8TWYdDscNObaErF
	+M58x3TzbkzM/BEDxlJrdMiIZ9VZ3u9Fm+ugxdSxegOO9420/eW4Pej+8pdv439XwRRNA/RPJc9
	pLrSKBt78PAz1H1r4BEca/Ir6RTzB8qD1wUTsYb81ZdGn2nSp5JQM9gz+xAS6RtgsS77bisd0qk
	tklPdMrHLZbF3H4n0LEnDYiVhdwyz3z0/CyzwhSmYonLGhu4DgBqNxJ9BFqifPqqkIYtwA8byB7
	zp4KilaI1qPlY2tI0tSzNtZso/1TX38T7LK6v10ZqQYPGVZsY9E9NUoVWO842hdtl/yQUHtXuln
	UDwZIf65yv/OzP1S0RsiWrlMfx5nQ7D6iLL5dBdTNF+V7tBI59+nJv5d3TTEpk4HmryZtmvRBkR
	SYZdIGFPNtRggn9rUdgxevl06+5lE2KhKhANhVZc32VcC+rg6h+BIhEnsg8XOI/pQ=
X-Received: by 2002:a05:690e:1c1d:b0:680:b37f:e737 with SMTP id 956f58d0204a3-6820e9971eemr6847187d50.13.1798570326277;
        Tue, 29 Dec 2026 10:52:06 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:dd81:e679:235c:5c81? ([2600:1700:6476:1430:dd81:e679:235c:5c81])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e8949b64sm12888216d50.19.2026.12.29.10.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:52:05 -0800 (PST)
Message-ID: <7c2bf3d7b0eb34609847639691f66a43b84aa2b4.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: release allocated blocks when writing the cached
 extent fails
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Davy Felipe <davyfelipe34@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 10:52:04 -0800
In-Reply-To: <20261229141307.781-1-davyfelipe34@gmail.com>
References: <20261229135901.763-1-davyfelipe34@gmail.com>
	 <20261229141307.781-1-davyfelipe34@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-29 at 11:12 -0300, Davy Felipe wrote:
> Hi Slava,
>=20
> I did not add Cc: stable to this patch. Commit f278d04be3ac is being
> considered for stable (AUTOSEL), so I think this fix should go there
> too. Could you add the tag when applying it, or should I send a v2?
>=20
>=20

I think you need to send v2 of the patch. So, you can add stable tag
there.

Thanks,
Slava.
