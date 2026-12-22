Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947552;
	b=VHO9iGJ6ZzJ6J03c5cCnyeg2mRZv7CylTS/m/npaT3vKjCAJupWK0nmPw5taicWhQeC2
	 VaF3qB0KRXio2cX73WQG05Awp/77SMxJ1w5hNueALODVcnJj2yJf8RYl9Vhzwsp1aZ/e4
	 3MLNxzfHEAV37mNs9OZden+Zf01v0Ul08krXj6ILgpMGkYk0/gHvKD6aTmdxRd6Mg1Xqj
	 1FSjt3MQResTnNRCyjp7hPHzO9y69X4GgC4r6cJr2Mqbcz2tSzXV1VK3rLGd2neg67ZYx
	 knkX2VVvFakXmx+DHqbTkBgxhfhJBJxfxcWyyF704fpNmLfH0s7aJ+Hd5V0VHxdAM6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
	b=vBcaKBJ2aHMcOw+xnouBW9hKyVQA81FFPZSeIjr26ZHkCS/44cn8IVh1Cshe14E7AOIM
	 oXnkz7U8p4I2Qzx7rLW6Yyf/5yZ4sN7uaG3taSZLJQ3y6oLmdfzlJoIvnmCqfgSVMZSnf
	 5JJKkkNKrmvWfGJaf+xYVpaAFWpWfduOZ82rfQjYMaB4rLF5+xbNxbZUj1zz008tIZGe2
	 oytRZe8BGQ5cZNv+huSEbF0CB0l3j61R9+akrjUsDXdKiEdrc8F/RMfiGWU3cRKlWtjb+
	 IaR4ETkrSVVYa8KY6eik3QWf7grl//8GnVRDRpMg7NAAl8CPzWEAlHhBbSK5/n0t1Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dXgHzZeb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C511606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C511606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dXgHzZeb
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so958004a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:52:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947545; cv=none;
        d=google.com; s=arc-20260327;
        b=MXvQWy65F5wQtMRE8Jmq4Lnphil6xq5fZI7ca/bGSZFQp7u0wVHFe1wNlsWPLgEywO
         oT/rPRkw/+1WJclwoaOumS9yHcSES8PWMaT5kEOVdpU7N56LFHbV/Nl0yIB7sQzTdNDV
         GoCMLZ276E79EFgzqa/SthN/hZGV+x3bufrQxBV8yMPjzH0zQ6q5+ZoUDyx5nAb4bk2Z
         Mg163/6h3qIK/bRohq+juQjEvW+F05hsb6iZo+fVD75SQn+CoReNAd9XsAvs8Umjl0x9
         xI8b1jw27jDVM+gIKJFyZfx6gHufuF7eQnhNqbk4R0FTgILQ983gfr8gCNVxQRPrhgq4
         aPNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        fh=T96n04jayXLiZmReNR4pr3RZYp7TqsYTafsPipJRREM=;
        b=ZjfmOd7GHlqfwQpSCWkAKBYNuGyrGmB68iWbSk/+V7iBm9BhGzrwbHPBUmRalyDER6
         955A/k7pDwrUzVlRV4OO78rs6+SjZeuIbIDmEDHg/NjF6XufTYDx9InSbxH1J95+6Sji
         yy9FAn4vBXwq4h9sdfzzXS3LgcNo6RJNhVtZboJwZGCuNu8oDUj3gxYb0bfxcWBcP6Ey
         CyEEJpnu/6Zde4Or2+iRvnb3Q2lJSqogdtzqfWhG8qCn6RvI3vjHGzyOFxEiTGZix+O2
         Zs4pJ55wtoZe6gSkcBvrboIl0wqqFwmg+sA0zYn2bUM3RpjVnj48Nkj+1Fd//BezUKUK
         tcOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797947545; x=1798552345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        b=dXgHzZebiVTxzevEREO4MM8AHW2T7gQMqeXTqsgWE9tB0izAcWd+T+3ByzU8KQ09QX
         x8A1Og3zZjM1nYl6cKdKWKpz2YzPqryT6CIzuL89/bY5xRmAgZanYj+lUHIfyl+6s8xy
         TEaco+9tPekmite461ximo5IDizQUXAFy5OonGc8WsIImDkY6R6NLVWpeiU5KbEP6Bfx
         MWuDISMdmXSYmZmQrpEdyimVAeQnpJ+aXt1esR38F/WhOEbupEuO6izXKtGTCqX26A8d
         H5bcnGSNaZ7zYjOzzXTLmvzrhp6dDe72Z93kddWaSJWCN5bxJDDUTNSdkjZyDzsDtLFa
         p0ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947545; x=1798552345;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        b=SPYqtJCOtR8ApLZPs4WGHKhGJEZOhoezVfLJ8qYun26s2QaUanxSXBSWm5cP6s/6mS
         jtPdEawwGiKswqA3lIFLIdLAzxsRd3sq5rVRh/ipeI0wic6DY1CWZqkmza1yikLSkUf7
         A6IgD3haupAMBc/8TTq8cXNB3YR7+66JyuwmU+zMhZn3XKqn23ZzNjb3CguhUZHcTjKd
         UTTnCWPsyYZ/1n91TcOFPeA8S6ZZ+JG1lCu34Uyt/KtUvg8iLSj4soxd5E0JziaPUzdV
         zsPqvxjBTSEutOGxXvjJql+pDVGNuBloHLNu9oJxnf+hhv5ZqquJ7E+p6IiijFu8hF9f
         /96w==
X-Forwarded-Encrypted: i=1; AL+hErH6lr0NeJIY+LiJT1Ks4SrKy46WWYYGGU9U8/s+l2QixM76J34CacEEMNKoDMjGRTegUPairmwTQq6zT1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhcNana3/LMrKGoTY7DoEMC2dbw/luH4ZrreQ6CkcYFgbUr/qC
	hkJdJ9U4IlTDCXfVUMcWXs3SDEPDgPblYoRKRFQKHY8PxGY4NzzWYwArMQm+1/PgGE31JxAvl9g
	3gmuJSA+bnjXsGhSlifdAJ6345FFmrAEOwQtXQ1MKhw==
X-Gm-Gg: AZFdTZdhvNZTqhfpTTBhz8+qCfcBa7oeAfJlQtFuRqhl7WD7IiFzelDD2G3xWlAbk4y
	zOA7vRg1BWHpeRj/fC1Dkl2cPKbjoZ4T1JOMS75AiMZMGSE3i21oz5PV8+ONghRKNkgi+XR1C86
	seShY8XkuRU8XwQZd4oFrAciHj6u0TkEoVpHZp7kStOL05b4sMQ24nLBc+VuwcKsFSnVFDTzq5f
	K2MPlakDiJEQWKjYVmzYEsmNZ7+W/b51hYApITAIyyNIZxy5LeCcr0BKjJHNgbeUCSMXrIBykkl
	riB3OJz530L6t8PAGTEPWilcQMcA+Gzqx7XCVgKvsbOp4Ch0vl6vidUEvnOfZlMFmwmVd+95R4N
	XvbVVPPwf9XZJmWREo1/apmrBcfUKWfUUSE00rDyjaZ2Blp/EmbQw6jnredVFqfRA514MNV2Vy6
	rtmz6fL70yJapW+7bdPVyjn6LGu1GrNuFx
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id
 a640c23a62f3a-c59ea828400mr138034166b.37.1797947544916; Tue, 22 Dec 2026
 05:52:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-36-max.kellermann@ionos.com> <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
In-Reply-To: <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Tue, 22 Dec 2026 14:52:13 +0100
X-Gm-Features: Aa3M54oEPwizmplqRdhEU7dxMkOkrzQhJ2TYtuDiTYSn5BvNvibR85QlT9vvbRg
Message-ID: <CAKPOu+9MYp+TAw8EwszYXMe3GvpfQ9mud8P5-oDoxebUxbmE3A@mail.gmail.com>
Subject: Re: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap
 can't be exported
To: Xiubo Li <xiubo.li@clyso.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 11:39=E2=80=AFAM Xiubo Li <xiubo.li@clyso.com> wrot=
e:
> v6 loses the data in the same way when allocating the target session
> fails for all five tries and the IMPORT arrives about 4 s later; the
> base keeps it there, too.  When only the first two tries fail, the
> retry works and no data is lost.

What do you want the code to do when no reply from any MDS can be
obtained for any reason?  Wait forever for the situation to resolve,
in order to avoid losing data?

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
