Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796085727;
	b=Gam9yaM0stmFC1oOWXmRR70cgE9F1WEJpLM7BGVqaArhJlPYfs2c8+1a9yrSeXyITJ97
	 7uHtBrGCoLzpKxa5mis8QRPMBMy/Ep91EzqClMZX4JO5FDEmfIrcI5W2K3v8uH0bKVBSk
	 IHBEOiQiSRc/uO38YSwC4lFIWigJekePt+t+F7nWEMuA2KRYpvFUPN4NwE9jP/5vJCIDW
	 5mG3Mn5uFWH63yy47qavHhbTPgn0hWKdMTILz6mx+CxoJ9XJbOt71Y9FLmCgYKYZvqdm9
	 crujPbaCMPjFKY28G3Yvt/kfvwCK2lrw0sMunLntbzV9HYKGs5yJ9fQmcGOJHHu7zaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
	b=ONF9rz7J3h3vVaU3hmezlLfXv4FMfCUwJvnE5wRLWhtTU3jbIFl/vZEPrxQ2jIhU18S+
	 0KntxqeVXLZRkrjJqbLWI4ugyT/M0neyJYblRAth7dMKD9yS2wtHmGaPXV16g9y1v+CFW
	 4BAPrpSWIdyeHzNZblXDahNEubo38uKjzl2Dosb0YRCR8CX+mS5XD9PBoslqkkSxPR7RT
	 WkvNX/UFauQ8L1KFPt8KbDBXROWkKFNP6+S5xcHXmkpGOHCkQ7CAkZXLHmumtDNkREw3P
	 Ggx351aaQZMrw+ueyrMfY08lgOL5ketrk2Sg8ZgzB5TuORviYH9caDeIhofh71WEf7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="GglvV/d0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562B9606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562B9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=GglvV/d0
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03eeda984so60453675ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796085722; cv=none;
        d=google.com; s=arc-20260327;
        b=rAg4rh3X3hukl3cyQt6+UeyIsBYdAgrUbaXUEZ++4SkcVdpELwFLGs1hTA+4DIsmeH
         aMiByEgZ18qPhgRju+Cg7FcbT3TYAt7DMP4CAbLe2s+/fnX/nbUDmIALn3OBJrMEOvbJ
         VTwuaCIBco6i/aMYU9zFEaxyCnmsuLj9OCHHgdnbUUggLWUxEmBjO2NTy98MWlNU8ZuF
         ZOmsmOWXgGYNtUUZmV9Sf12ZA4Y6NxRE8uGi5P6zpJS7NyTOEtgYiu1hMEeMIp1NdwD4
         CDMa0MS8kcAEQiyy7IwEwIOszTko/S6N4ha+SAcm9XLv21pVH6nSN1uGlSuLL8tVd7+u
         I+Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        fh=TRa3xc95dFECF41i7YE8snu8CMn5VBpdy3zdmU8R3Gg=;
        b=k7zX0VGRGsefG8Vfu2qsF/YAkfWcNvuvnPDoNHYxD+7Zk77a4HBtG82w5+v6ZQu53k
         FwnExUPLYc7kBhbrRM6fwZ1BnJ5l4QgtX6n2P8XVdW86gbXGIQtN5HzjdDzzxU0TGxPM
         GKl08EiBE5n5BTKlgluPZVjNkaV020o3tPfNRBS9cgnufr2eC1+CNq0PXsWDL4/w+o8k
         by4aFrMamNn0aadA5TykLuMhr/NgEyiDMzR7A10lgrF2OrqCPooidxbBt+QA+3Nr0p1L
         sj9BcW/JyXNgSqwJ1Dn+Y5Bcunx536qE7IdxlTy1A5+hpEfzzJO019t1+r9uMEB+RDUe
         Pu+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796085722; x=1796690522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        b=GglvV/d02x6bk9vDLj8/+y/CWKL4g+cpEqgIQqZuAPE2GjYBq05OFDth0NEsc1dRSX
         6lOr6MWUgyFhNK5qAlIrVsA+aVF/UL/IpFKHsgUhKDHgx2hRNSJl5Wmd4Q7w7YVYmMqg
         QHn63rkhrqYRIA4DZthCyd/Jx3tbYZDjnre3sQ0mULlJ29eb4UvocGcfpTHeWzip8JCd
         QBDLkElv3dhrtZAbOOMmWhBPm2O30mf8UDEcNAVBn6CyAv1SzcxHR0edONkKebnBEvSb
         iy6/kUWB/J32nkWsgRNNJJVpGFPPEqGTkJ3DAXhRA1VEGPRrkpBW0M7tX8Xn4I+8BDeC
         P3vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085722; x=1796690522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        b=OyzX7i6TYMTFAeNDVg56yZmM54EBPV2S7wnG4FKEfAEjxWvLqI9UldtBgyIWh0OHtx
         5q5ZLEhws+iJ9gos7IBK8Uqvx7bh+SY0MMzv5k3/c8XYprDY57RNW+M8w+wUsc7G7Dbd
         lOYXC1bctxvbFNzUop6uo8WGjndmPF1fl6OOpcWtCwa43S9nmp25F7WNqF2YuBr1+eQp
         /7OzG78y7Qt+rf3FD+o76CFuV5tx3v+cr59BGpzPr/Bojy+wxfmDtkwQ15x1G50jNIfa
         OWmI0urUpL84EiaDYXnf9gN8RfG8s2w0VGYDDl1/6j1rSyB3grnwQvF0+6BuJoldOQG6
         SlNg==
X-Forwarded-Encrypted: i=1; AL+hErHhhLA/vbxsYSNuoYeJUIAT+qsAXNi+k0UgK+jRrwhTExXgiiN7ERzOAaEACq6D9YMsQJgFTVGqmyasC3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hYPoOk3xE7rvld2AXX3lR1NCK/x34nWOzgRPF1AQH1TGqKr/B
	q93nTsJYiKzTr62H5taYE32tNcU43YDEzaLaf923U1tVS8y9a/oJ6YiK8tdnfQdi4vcuPOoezZJ
	EvIyc4NRzs5sjE/BDuQFCnSTeEYALNB4Bpk4Nkh/f
X-Gm-Gg: AZFdTZc15G5bHOT1QIzARvasj3hzYgzeShKi3QyfiCEcRxJoYKrGVFC1BWYTZPHP6UA
	zqNmhIWbv5JQgR6P919v2VJqAnm502eJ3zQXgrlC7v/6sbQAEQV4nYtnfLQGcQBfJu+RkCYqvfC
	KYcoYJFRR5wjuxnJuQt+usdamCi+jW0KXr++9yYnLbcI962FUxlHg5bGONTTD9crw02ZnjSM2Hr
	2hYz2YVwkvVC932e8N1nM2+gajKOmh5TJnNClCXXUKgfTCk2MdTxwawW2gPNHk6p5MDrNm6iO62
	ELyrt5l2RiRTH2ogWgldXWO9W8hbhL4k0OLFsBfKaIAlJ2IZs6bxdigA24P7BOo+Oj96XBGdcge
	769040pi+9t1bRJwa/tt+ddIZD11LQjsXfu1P4VOhUJ0S2xDkJqZ4wnwMrOcR1vp+9d1b
X-Received: by 2002:a17:903:19e7:b0:2ef:e044:290c with SMTP id
 d9443c01a7336-2f03f1a1bd7mr364034095ad.25.1796085721666; Mon, 30 Nov 2026
 16:42:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110122939.45373-1-jiangjiehua1@huawei.com>
 <avMXzjF9hIcTVc9c@chamomile> <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
In-Reply-To: <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 19:41:48 -0500
X-Gm-Features: Aa3M54q-6ZZlJzCLGZWUa15PxgNO-n8FphAktwOkP_NJk9_uWD0oVLMIudXDNig
Message-ID: <CAHC9VhTQZ9iK1xSEzbT=8eOKDWhL8nw=i2tfLBXqvHgOGuTqtQ@mail.gmail.com>
Subject: Re: [PATCH] audit: fix incomplete NETFILTER_PKT records and return void
To: "jiangjiehua (A)" <jiangjiehua1@huawei.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Paris <eparis@redhat.com>, 
	Ricardo Robaina <rrobaina@redhat.com>, Florian Westphal <fw@strlen.de>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, zhangchangzhong@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 8:35=E2=80=AFAM jiangjiehua (A) <jiangjiehua1@huawe=
i.com> wrote:
>
> Separately, I changed the unknown protocol placeholder from "?" to "-1"
> because ausearch parses proto=3D? as proto=3Dip (strtoul("?") returns 0, =
and
> protocol 0 is "ip").

We should keep the kernel as-is with respect to "proto=3D?" when the
kernel is not able to determine the transport/upper-level protocol as
that is audit convention.  From your description, I would suggest that
the ausearch behavior is a userspace bug; have you tried reporting it
to the audit userspace mailing list?

https://lists.linux-audit.osci.io/archives/list/linux-audit@lists.linux-aud=
it.osci.io

--=20
paul-moore.com
