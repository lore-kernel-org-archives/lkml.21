Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631377;
	b=DoAitDu9arxi5reehCdxH9o5/ium2MWwMWJ0xkDrh3RI6Yr9qH/6sV0VGZBEZLvsaknU
	 6goHEJVMki4P8MHfMlRIxPUVrVzlmYUNcXHeN9pROOXOytFDZr72i9NVAGgLi3zCF7ceF
	 5D3dKz7U5O3/z1iqqzgkoDMVDxasRWJ3pUF57g7M+7EQ8Hmw+PyHr0TvhwQTgdG6KrDRO
	 ipKF5YY9zwyjjHx8KrmKG2e7p08pwuNCTmNbO+X1mszciStUd2/djNoBaBt0ql+alAXZP
	 ufn6KJy44ZX9wANuShKorXz/aL8zupA1cnm3vjI2ItRH/6261nojnLe6REAq4yX2mtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
	b=JdsEx6f957CnoXkyNIuyoftoHRSSQZ/h8Hzfq+SUOEwrhEqXyUgYbIMDsjz9OF5IGzhT
	 HRzwzdUQwrA/qWzKxuE1LcluGRMocJt5FZbuew4yu1zUCKJ/ROJW8I/4xA0rEqf/ucMx3
	 x3zjoxvScWSRU5pgiCH+Mx/rXL8u0WQBJKolZFRP8+HlsC/ZKtsLohfXgmV/Zr7zZ90Wy
	 F0jipyebZ4BhfaO/YohoXnvO8BP+EwHKTP4F4vmnJwsjsTlPegOZu0hYk6V3B9IpyfLvq
	 OfCVl/1Dy50zkqJN0L4vv4kb4n+XNpvOTCsLRIBpgL0DDbKMzB27dxh4v0CAN6nzAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z+7Sx+pZ;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEBC606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEBC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z+7Sx+pZ
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so3500695c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796631376; x=1797236176; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
        b=Z+7Sx+pZyKZdj0QMrkY54UErMl0qo76wadIHBQSGWWDVmuobIr9P7p4c51EhmVwcF6
         Bvoi+Kr+JtPeJuHHojO6D/FqMX0QTZ5gh1c4cWodp6h3dP5xQlmtY48U3ALthVSLrGkN
         4Qr6p1ujtZocTBP78UuFclq0MdTt/YL8w7JcHgoqfQzeX1hU4mIsc6RHh0d4dW7A4PQA
         9zi55r7hjEsp9j2IC8Zpm3KjHiE+PczesFMW9OxU2m7aefwMktTl4aZ1afADgHWaKWQD
         O8q9XrPDxl4xcSmuO/nhSItHwvMs8Wzj7kkAw1M7chk5F/yqEQFqwyHRMAxaqHMCijCM
         UysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631376; x=1797236176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
        b=t8c69ikdzdlP+XOTHxdP9dW0INJumubBbNZiqqwb9oSAN/TtapYCx/ebWBOqqt/Lvi
         v/yRGDwXMP+pepawVykDs/ZGkyTISxuiNm3i0tRBBVAV/f3Ghc1VbUNAnO/5aTPzOR1r
         Ty0koov/q2+4kn7cf96kfAhLarbZLmzlyQ+7rhJlo+/TOU+iMzKjZ8jWIqwoiqqxX1rD
         8QXC8WrT6yD42Xf94esDCtubKbG9lMir2Ga1Ad356Y3DlZhBUxuSto6i3eSthKRTD+Fb
         7Tzde75JSlwWHXwxCHxDcdiPc4USQF03c0y8MZ9pwfZD2oQX1u2XwynsLrIlncwm27ZE
         5aNA==
X-Forwarded-Encrypted: i=1; AL+hErEymNT38ziSTXdAcoSl5bjpaUyVALupTUslegn84L2N2sd1QECJ2cAm15CIKto/GtDd53I8O2mgUjH+wBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8kpRZtK/DXrDPAix62J1FBUX+EJ+bstjP2z7z/IZFz65zNalS
	Fa9C9VHQRkLXEDGoYy+7dV6Ctrzax+1R5i+qWwRGXsTO+sq+AgX3B3Qoobm03sOaJBw=
X-Gm-Gg: AZFdTZfKQQOv5kCjHHu4j8JjwrzAKlSyPj58e4/+QWY3CsdiST1dyDORzzcngGwNqWB
	LXOkGCYVLy5hm28oNrFukK1ryKjJvpzIwOp/WmzH4HU8v/ePDw2mHgIVEvPcQsZPivkoLDbqnb4
	o+bZMYrUPuk1b/cp7A9+CI137kP4D3i/wkeKictp7h9MMB27ASPOijeJXiT29qhpIrfzoa3h4Vx
	A2PEHuwBzzWDwOsLFve+U3+LHbjAldxqujXwuF2RfS83GsjCYLWyNGOc4/1ElONSTXtPCC4ISsB
	D7TImjvrPQufqNBv5GOTSrk9YyqQOnRN4KFTI+QPtbLIGufX0RMlEZ/xXODUzGolGZQPE/F633f
	uO/DQ1AmjasJgFxSbn2OcbENV8j6HGMRJLyzr3m7gi0DlKavrX4uXiQtiDHNiuYrfGyIF4gmz+e
	P5AWl1i1yJEY0GFzsA6KbZ1c26bH4vsS4TThqqtvTLWyRgcWRi1LM6sVq/KNeQa1RI/yGM+EV/1
	pQoFtK8Gu3ROosFuaqCtdWYTyKqUyHHcIJEqZqRQJNI5iuimvZ1dqFxzBJFgpJRoVhLkz7JaT2n
	g+sqE6gthEtqy44sIdm+V4aO7i5I
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr9390415c88.29.1796631375405;
        Mon, 07 Dec 2026 00:16:15 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm34010189c88.4.2026.12.07.00.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:16:14 -0800 (PST)
Date: Mon, 7 Dec 2026 13:46:11 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Ziheng Wei <zihengw03@163.com>, Viresh Kumar <vireshk@kernel.org>,
	Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] OPP: unlink opp_table from lazy_opp_tables before
 freeing required_opp_tables
Message-ID: <axZrS34NkK7YzeCd@vireshk-B250M-D3H>
References: <20261204031243.1758640-1-zihengw03@163.com>
 <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>

On 07-12-26, 12:36, Zhongqiu Han wrote:
> On 12/4/2026 11:12 AM, Ziheng Wei wrote:
> > In _opp_table_free_required_tables(), required_opp_tables is freed and
> > cleared before taking opp_table_lock and removing opp_table from
> > lazy_opp_tables. A concurrent lazy_link_required_opp_table() holding
> > opp_table_lock can still find opp_table on lazy_opp_tables and read or
> > write the freed required_opp_tables array (use-after-free).
> > 
> > Unlink opp_table->lazy under opp_table_lock before dropping references
> > and freeing required_opp_tables. Release opp_table_lock before calling
> > dev_pm_opp_put_opp_table() to avoid recursive locking.
> > 
> > Found by LLM-assisted static analysis. Compile-tested on x86_64.
> > 
> > Fixes: 7eba0c7641b0 ("opp: Allow lazy-linking of required-opps")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ziheng Wei <zihengw03@163.com>
> 
> 
> I reproduced the UAF on QEMU (KASAN enabled) by adding
> a delay around the kfree(). It goes away with this patch applied.
> 
> AFAIK, The same window can also:
> 
>  - leak a reference, if the required table is linked after the put loop
>    but before the kfree();
>  - hit a NULL pointer dereference, as the count and the array pointer
>    are cleared without the lock, so a reader can see the old count and
>    then the NULL array.
> 
> This patch fixes both too.
> 
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh
