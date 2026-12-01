Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149622;
	b=gXRlv9s3DS9xvahOeO8MG3Qpgdf00kqbs/jNxqJ9WQogLGeCZxYBRtiIMHZC9wtaWNwr
	 f+zY6gjFHqk+OsbnNiqmd+8hjMYsmduLdIGsnPPwD/ci3klWjTl3i+5RUi0t6W6hulRDB
	 qnoL05w7erZ6hKOKqCSvf1e//6JYKY1zRz8KA6qG14kq6RmHu5BR5r+PmMZcPbwIKZhTO
	 rcsn1qf2gh4sph++kREgPGgKTxPn7k3DRQsT3Gl5tGzLg0UBLyI3KoEHOpgpGbnZ4yMfn
	 aZ+4+hWQnIx/p5Lk0au+Kh4GG25grKQp+Efa4Gvmi9QzrW4JxyBgpCZzJjxEsT29Gww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=oRy9dSbY2HGSr76E9+6tE7tlOFmEKKMwe1yX15KraXY=;
	b=RLyDkdJb/R/e0gIb3MU2LfRR0FsfjpMcae6S4pUSYIaW9HjimRu41Vr96zNm+tUQb0rL
	 mAVJzkLMekUf7gIyWXQc8wTLyaMTBnpaVbbcI+pyne2mNMc6PDTxN9B4Pxry8Suu3NJhd
	 IEa6mdIkICCfzuAM5pllFsA8/voj+bdv1tSk2Wmh06zZMhvqMSVvlqBCLwH7+/MmFmOMo
	 PQflost/TWLok7834EYzXHeeiJpliWtPwE1+Y0+Pd8KrIxmT8HOGH6ypk++ErdWQKevqs
	 0cQhsgfeAB58HHSR2fQg1L+Q10RSAAhIL2BwRct0CX55G3SFwxq7wAwQOpaT8QsRBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxLzPJBB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF687606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF687606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxLzPJBB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso112354095e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149620; x=1796754420; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oRy9dSbY2HGSr76E9+6tE7tlOFmEKKMwe1yX15KraXY=;
        b=nxLzPJBBzwFIlI7g9joFPJw5p0lVSJ+yvWOpn7jGE5lTiRGVunTbslkUXqjgzzOMvN
         bH5fFThMiLU00kR0+xoutJl2y7/FjqiFpEHWBmcGWaB3Whfp2XnNscaewvR9pL2q6oPV
         sx4z5RvUvJPyN30Xjh0tqgDwQISc9q+/Z1XqCjev8/Aq37qI5+vsnFdirXZKfgzeWBHT
         TxtkGDpuNX6fYo9k50VKt6olCHIo/FheJxRUa+RP27SLK98aDqnSTWqfwBKW/UGrpwL1
         Nv+IIj+dqlWrqm9tzjRfZWw5hvjGFamZvpMfKa7H5s5VcyCTFP3BfZZOzDEbAfKD8lMX
         lI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149620; x=1796754420;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRy9dSbY2HGSr76E9+6tE7tlOFmEKKMwe1yX15KraXY=;
        b=exh7AwNjdFhk3GzV1O6xlkkc7tAYJt/H1uL1vR+9U/lYl6eQ5VIKGf/QtZKJ8CT3A8
         cb7O0JsIOr5VYb5KN0PuPNYQBv8QUhoE1eAAQHqHRjiIIgQ4JCGVtYGB+tjIqu8rPwgj
         ZlnWdCZYLA5xOB/Cq/GFvZM/1wG/OufPgaE1W0OAWbQ8cL1xxoU5QoLSJHchS2QVGwm8
         z3BV3SHMHHv81hS2TaXImzlVCwZD7CafHEfqAq8EMw0U802Vr5Nwgv+Li0B/lqyrTMHD
         WvSWt6cCaPItePBods/AP4x95pWLcRCSyuaLHbcDXsy+rsDsnTKwAPpD7ItTwxLxxQrO
         V2GQ==
X-Forwarded-Encrypted: i=1; AL+hErEu4u7/Ylbw+E1l4C1edAZR3zEQGfIGGlfizvYskl/TneNbPUU///ItiKoL5EZ2joAzCMess7qiiiHVxfY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3ZQGhupEvgve0FJVjFypuZGEKtGK9y61924542GTGGJh7EvCb
	Fsk1iJ8zxfRiZG4u5lnZDVJRWWwRYuxjhW/Y8XT7iKlHdvBMRB0+MVHW
X-Gm-Gg: AZFdTZe2CqOZipDBZ2EGkbujdO2vrJXIjgqNblHmVWFv/+0P3m+NcTFIfdkKXFWgV6b
	jth3ve+11yeyB7SpBTo737DCG0VausX6PIVs7BLZ214xPyLSBQx735pkOpvWgOAB6+Ct3PqGYm6
	HfCt6ZagPkCHoiG3/QPehu4bNZFlrnqHyypMq2FUua11DKHk8x5j4PvA33T4UKoHhPxHdFIt5Zl
	gad+/FCpxFLS3q/lPSD0GDdC0g5RuPU1OYHBoZ7t2IJmd4bN/qoKlHbAFOMIB4mVsmADAho96IG
	bakM8oJReKBBrBpvjfmRaTOZJ0S1bMrTcVTgbaywBtNdLUBNNunfxh3+Kqa5YJe4HIqqZbRqOBR
	/VOJyBik1YRxOP1drjfQ2sN+d+PCN3bdXgaSaymURdCcmV4kQspu650IMObVwCyzr1BTc1DPNbo
	gIFtwo5b1HJW4zceofDdpsmikdWajWEa4E5k0kCloMejcj5MFZt6SPykQxuJ3jGG+sbay5jM2Z+
	soDe/V6xfZ5KxjtNx4G90F5i4q/WII+24SRD4QM4uQ036byyy7l9fn87kmsp/k6wSRN5RMttlFH
	Z+qjLwQ6bdjdS2mB68ttqQ3lDEuB9l4qmp+dOkVFNP57UYobvql5KlX+P94C3Xn3
X-Received: by 2002:a05:600c:1d09:b0:4bb:66fd:ad68 with SMTP id 5b1f17b1804b1-4bb888160cdmr813271375e9.14.1796149620066;
        Tue, 01 Dec 2026 10:27:00 -0800 (PST)
Received: from [172.15.174.73] ([62.28.7.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1154671365e9.10.2026.12.01.10.26.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:26:59 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <fcc0c45a-ce07-4732-9b72-a3f23ca0a874@gmail.com>
Date: Tue, 1 Dec 2026 18:26:57 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Randy Dunlap <rdunlap@infradead.org>, Daniel Syauqi
 <syauqicode@gmail.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
 <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
 <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------avs5DMU6fl0McXxUKEIxlTlO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------avs5DMU6fl0McXxUKEIxlTlO
Content-Type: multipart/mixed; boundary="------------Z02niWmtKj8mErCgErKdpJKU";
 protected-headers="v1"; hp="clear"
Message-ID: <fcc0c45a-ce07-4732-9b72-a3f23ca0a874@gmail.com>
Date: Tue, 1 Dec 2026 18:26:57 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Randy Dunlap <rdunlap@infradead.org>, Daniel Syauqi
 <syauqicode@gmail.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
 <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
 <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>

--------------Z02niWmtKj8mErCgErKdpJKU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 18:12, Randy Dunlap wrote:
>=20
> On 12/1/26 10:06 AM, Julian Braha wrote:
>> On 11/30/26 07:52, Daniel Syauqi wrote:
>>> With CONFIG_LOCALVERSION=3D"-n", querying --state LOCALVERSION exits
>> Again, this example is quite contrived.
> Only because "-n" is short. :)
> More realistic would be:
>   -next-20261201
No your example wouldn't work here ;)

echo won't process any of "-next" as flags, because it contains non-flag
character 'x' after the 'n' and 'e' (those two could be flags).

- Julian Braha

--------------Z02niWmtKj8mErCgErKdpJKU--

--------------avs5DMU6fl0McXxUKEIxlTlO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw8RcQUDAAAAAAAKCRDElYPCBXNxII0H
AQCERPpB7QHFjOpH3rLFwNeuxJDNAbBnfkilUrs0KeRfsgD6Alp/zlJZvBk3fvJFlaqG2IiRNgf7
nGi/w0Pwu9D84A4=
=QSl1
-----END PGP SIGNATURE-----

--------------avs5DMU6fl0McXxUKEIxlTlO--
