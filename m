Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653326;
	b=hJooaNMMtNG8Qnz0rWL4WTzO0PR4Ej+oBhqTKxfqFC67cOkKuf+8z/J0cud23sctfHb4
	 puGml0gvXR/wq13op2ljvbGUfGP9UomWDI5HifWUqcknQwHWrRyQ4GsKSrNt6pWBzOcB2
	 +kJWxnXqVzDsRSrx1/J2RSPr32pP+h16buhP5hBMCza/jmRZVZ4ixz8PC9uDlR7MkLYEP
	 Vn+ZSIE8fKIhDhpgquEO2DNthYbnYsZ4ts5ym6DCudE+Yt5Toy8TOfsNou+JQzUSW/GtB
	 ILAGUn3Be/5NMb3jcGDrISilG6lH0+ystUmc7VBCj18iI+LzDYV+/Lzeh0i3XOGLwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
	b=GNzsMt2IoZjTkdMjRlRjec7DNwYOTBlJwhW1kJCJxSoeLQRDZoAbEasRNYDjbypuov13
	 efITs9WJDjpfYOyStBDMGFOTldwex0eMpZa3P8eLwLt1KG3c/i2abTqXTi26T1tmsC+VS
	 VqNHkhc2jYammzNal32fCLxApq5FzBzmKipj2cTOw7rHUt4V5GzSCbKeRnSS6rQUGsCv1
	 TU5vuyeZckBDsznGeIUMv8aZ4ezYbtF3WdXqte6FIUJeoPBagACJH70KBFcI+rwZ2L+hP
	 1E6tCrxj17JE1gneRVPEweYdrUPXg8uus0XzHRzPmQGrFtVT902OBrbHcupcFxZdZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZC0MB3qq;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C2606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZC0MB3qq
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2567019f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796653324; x=1797258124; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
        b=ZC0MB3qqlUijQ0JqFbBtAEhzBHo6Nupu5XD378OxSMMvAWnRoHu3LjfL8tiSwTnSc7
         MctLNYn0u/yb/OQ/OFtAdpFU137azmy/hvi9sKa/G1wiiLF3S+1Babz4LT7870yjN93B
         cujM8pBMBscSmR0cYo9BCKZCBBAmld5r2WlaTuRI77j/dKuiis68J8cOzTAeiaT+m9pe
         PO4YdFtKGCpe7pUXy+0N8BHXVKOg5ajx5LlGtMyV/u7OelmwqL2FmG16R5zUO/QEHzg4
         8xZ0ax0AKfBipRLGDO8u6U48ovllbE+oKBDRKcXmpLYWL4XdKi9xK6CPx4j5hFr0rWsL
         uVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653324; x=1797258124;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
        b=13Tj54ivOywSo3vh8F9FGnGtQrit+k2Z9L05fq3tjK0Yx91KSyuWbEf/vmDOiyqWs1
         F9f+OA44hqr31CVO4h8SqBW/ttryZk3I7ZmMmOYkB6fJCOnHUkz0WU8z761lxkYnp9f7
         q+yBqGgCTNGe++scMFVJOgQbnAFNB01Zmt4HOOWor9APDLufuJ9Lr30c1EPfXg2lcFZI
         KmnUvWDNEAjzvN6ECdHvGdZgL3hYS18kU/YgbyClagTaaS0bIGSuGGIal9crVEwUk72s
         Alxv5iImn+qh4iBwgjf2mz38dg6AMnr2sHE/YX6Q0RC+ehcxKACIwD7oOGwL3Grfflkk
         +aFQ==
X-Forwarded-Encrypted: i=1; AL+hErEkCSnazaiLtWK6WyFR0/Pbidnvptv88GBQtt+0yMY0i1g6GWSTfO+GMb/egmcIopONGJ5VGf6oQlO4RaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHDffpRO5yFufpYr+kpA/bA+8jhaZl2yNWpKYamtZXqxdRBm+O
	ehKUXgdLOQ86Vrtv2gFo/YdJ7aKh6e+jxoroKkv8bPiHpoyXnZdHA0AGk0avQBuwvf2g
X-Gm-Gg: AZFdTZfibGKQ8+JDJuxmozUr/RJ5IqD9cwg+UZkzKjQohDJKosx22L8ZxWLEzjSXx35
	yxM28ATgNGt3tJLU9Yj2MsLlxUV4lVmnEnQOKWiZ2eYFftr+2DieKf/QZXNKcWhIGjWkbRZlcz/
	uIJJGnREXydMV6sNNYecOu549bDVnFX5SK6azdNaI+XlgBkTma+xTHMRI/Vac0jJVMAF4N7WxgZ
	IVAoAVio81QQzh96Y8hESxMfH774B2Yq5Ex5QPxu1CYJd6c+SLjnsPbAliggdVggpCmG6uC7v+E
	biYRp67ExRC1lFxgV3TSqUQOieExeIpdraFa4IKlfPyd0J54JAJ3zrKZaXQsIqCHL35L0rV46xp
	HCji4+zXeCaaWQR14tnHYsmlsrjemkle1lctwi7yXl0JAaym2h8J9ktrM7885rZ5aJBQitU+KTK
	uXb4DYzGmSs81HnPQoEykorjaEAU9rJm5nMy6KZPBuRrQEpgHSZrAKLLfozbNrjHY6InOFAyS9C
	TjncJzrxzST85q9PLEyT8VzmUI096KixG0i4IvYjJJNDUcyimXOZQIFMGqf0WOGB3IcDiG+Bsq8
	PwhFGuIPu/fROBQy9wAlyj3Zw4EfKEShNJeCUInXV13dST4wbQwj7UI2lheiqzlbiE5WeYfAnWi
	LBWNNIPy1WpqvuwSxfN4fXSaRxkKAkQd2gVn+WYC7u3DK0OPYPJuhSult
X-Received: by 2002:a05:6000:2411:b0:492:cd78:7137 with SMTP id ffacd0b85a97d-4d1e291c3d5mr22472087f8f.8.1796653324438;
        Mon, 07 Dec 2026 06:22:04 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:b917:6cf0:14d0:3cb2? (p200300cf572c2800b9176cf014d03cb2.dip0.t-ipconnect.de. [2003:cf:572c:2800:b917:6cf0:14d0:3cb2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm23709448f8f.32.2026.12.07.06.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:22:04 -0800 (PST)
Message-ID: <01102b0073f2dd4284820355b133d51e89279be2.camel@amutable.com>
Subject: Re: [PATCH] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
	containers@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:22:02 +0100
In-Reply-To: <20261205095137.185320-1-liqiang01@kylinos.cn>
References: <20261204064759.49001-1-liqiang01@kylinos.cn>
	 <197b33ecbf0b1fb9fb941f38dfb26a068cbc4d82.camel@amutable.com>
	 <20261205095137.185320-1-liqiang01@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 17:51 +0800, Li Qiang wrote:
> Hi Alex,
>=20
> Thanks for the review. I've dropped the long comment in v2.
>=20
> > Then you can just take &ns->uid_map and pass it down.

Dear Li,

>=20
> The wrappers also served the GID and project ID paths, which need
> gid_map and projid_map respectively. I've removed both wrappers and
> moved the init_user_ns check into the six conversion functions. Each
> function now takes just the namespace and the ID, and the fallback
> still uses the appropriate map.

yeah, I believe you did it right. Sorry for misleading you.

Kind regards,
Alex

>=20
> Thanks,
> Li Qiang
