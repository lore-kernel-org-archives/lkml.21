Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187151;
	b=GJrkVUoqMUyDp8vumrrGG3pxXrljw9KOjyNZlHUqV1TEEQz/Zj+pSPniT48wOtNuXmgJ
	 JguaBElHTcc1aYItATiedh0jWPxqxzG/KbnRqET5BORYSS4a2ReODWVQfDN2CE2bqxbl7
	 H6mAW+rtnn+NV9+23MTBDnWjtVEx0KnHt41M913EtDckzT5hLvtCAkN8d5lC4iyXpPMIP
	 SfZ9gE26IxI4YiXm/Kz0cW3xxTOJNpZjmb4Gimz0cI+8CwjOfHeriCPcBdZbcGSmDQUHg
	 U7X3Lckl+9jyUcFsr4bgGLgol0QOQTqBIWit5NVY0IuEBmgRu9O7IfYyFV0qqyFlZ7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
	b=D0RBPEx7FlNPSdTSy4Mt/PKSO0hzBthMmytHAA2YmFZk2g53LfRIyWbp/IOjhzq7IBVE
	 6s6NAEJFkXlIKZxXziCLuDO9LZGH/u6hM/tvM4RGhGf3ZfdZp5U1dFlLXZu3OKcGgl64B
	 uZ5KJuzAj7aEVyT8gNQaugAJ2qwgkUWLykMG2HM/i6YJ5VNNrDv52aEsEdS/5CucsGmdi
	 yT3kU8aW2CN9jR7N74kGknyhEUvFxI9I7PC5EQw5jVbpO4lTb4vIriM6gHGIeNQ/tvXDe
	 0igvOSNw5xeJD0NV7Bu2EXd3nnOqRDri6M0iV9O8rwBQ+dpEesAw7F1mWzbwosvzM0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UqTUSkcp;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=L0iYQXTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82579606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82579606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UqTUSkcp;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=L0iYQXTO
Received: from pps.filterd (m0119691.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NZe6w2292704
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 23:52:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=P
	IHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=; b=UqTUSkcp+3GYb2woX
	pam9eW6BYJivFYi/ei5b1sEYAGOyX3isEfpPGq9BX+oagvFnzshYqucc43HdQEV2
	OlKa9HFrrCJb1en5SiXiJZVIwqz4QUyo6lofV1jQCHwfoGtQ9PQeJabbGq0xwiD2
	E68w1qUKplW1/uNpyMQTldYPNlBfePhOnYSoGEJuu4nTD9kD19t5aBRUXuLng7jE
	xHUfnqU/CFPoC8IUHKs5WeI0fEp4v74RnHvfn1zvkOJASKYj7WkVjbmT53H5u0XT
	aFpFfEutVqxkXXhI6fv2ZB8rG4v3NGqBhnIHUsSIwwbpIv8vaNixW+2up532k716
	hRV0g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4ja81vbfaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:52:29 -0500 (EST)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so459865eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796187148; cv=none;
        d=google.com; s=arc-20260327;
        b=qdMK5u8L/6LCFQaAzBcEfXG+4M/rD0UJdoO1mrVgDgSiISxv9MKfqEjHKEiED971P6
         zTLaWZIb+h2OIjtemMqyV395PH2aXZc7S4+wEyhgrQEynpay0cR5pDPK9ld5VUWfXCeV
         IFkJIzM/LkwrNV25FP0qJJtj6GBLRr2TYu+nkGBLR9ue/0VA/m8TKnmeG4OBMQU/98rv
         1aG05JaSy81NomMR/3JkleMoG0zITff9TnTS2UQWHU7DcA0fhZ7OS8iITJfE7NThoEtw
         5Wu5Rtdbwgl+hCRPZ63s8d3VqzvbCDd0Zn9o/2I3hTHMILI+waHtHErVyMS2HfWrh/Zz
         pDow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        fh=sf5gRnNjUASv0LxD+dKONqrC+8UEnDvXa43krGo1OUc=;
        b=QIY+hpSYUafXWdjI622gcfmc536Opow8FixPIM3vu2RbQLCErbdE2Mw7pnbIbxClMx
         hed/ZEfFvmXHF0/BC1T6+iUL0ywlbnxXuQZTzRH4am6gNZ+0dxToYluYgeWf8QNByJO1
         shNBDceGzyGStUWSNAiW2PKIEXH03D2yPEmvCfDfTSEHSzCs7a5nUVWAOrHVUSQipnFp
         t6ke4pyH2qonOoXy53i6ylR2RbYEI0sEcWgFQmqHRtT+Qng3MgpSlJTqkaMfK9fOt5/M
         zUG6n+ygdHrD3/YJKRuBPlWATiXmxT5TZKFuLRtSGeXssSTISPMwJGvPKVAjj69NN2ZD
         J9sQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1796187148; x=1796791948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        b=L0iYQXTOEVDSgI6EmQUG6ghU22jC60VspQxYRQnGh2GeMf2Je1EI5fv7Ys1ZKaefGv
         bEI6EKOA8b0Jz0AY3jvPXCwxy8KjO53nlmLEWaJU75syVXF/cf31BJ8bD1b+8ytdUi2A
         mwlhXQz/G5N+YkVN9EenMhONGZAEvTRnxudObc+/IkrzST4GaHFDhosEJ4vWgSzEPMW6
         efwiu35qVfghyYEMNFOqcNjsGrQRkBnAkyDllhDcHKnNmR4Gn2YIFz5VYgqzZlJsi9/+
         krb/0vGsRJDYpDylxV0sH3rDNyu8IYR5UAuU/UIf2oGdLMisDvY8Dmzye0bhJDBi097j
         jcfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187148; x=1796791948;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        b=sjhT3SHqKPb0b5FPJw1P1qGk/jnCacksxezXTMw10LLOUuKUWved21Nv0pSshmsrTf
         eF55RkGAnttf+GwHKCK8ZCWeVgr60kfrAfAuJ6kntxM9Q3vnZoYm9hjirgLRsKD6jJA3
         L/4oH/SOhC1CsZXDKfJ+YnkFeJwbuz7ULOLXx5QclKfwnp5a8mnVzmWkL15Q7mZMJa0B
         CZLYLIrLKny9FN2dDqsraZpyNCOek93sFSHqsVeK8dN3WzWV6iq5C0Y3tljrKhl62Jky
         b87xmCaDpLu6QliqXNU7J665xWE4YezgLAB4P6Sjv2vGvF9M2rjGQkUuc/CXHLxVp0hX
         Lc9Q==
X-Forwarded-Encrypted: i=1; AL+hErHjRnzsOhQ9YR9Xe/3tHMdSR0UeXuAE/C8FcG2nWYB7igPWpqdHYUP3MJWMbpZ7NvYSEjNK1Ev7t4OiUQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5pR3wuuEUoOUBxVTal5D0om9D6EBq06/Uud8bMPFeRIJQNKNo
	q4RAbL5WiF9A9RTvpZ24nuFUiArlHcijPh8BX/p1YePMFrAnXTMQU0mwfRtRqXrpvgz8ic+imO1
	sDSiguSdEuUFManisnlVauTusa/C8K/AJwGMlw//1UBc3p2/buno6s/yNFqxlKtldseh5ARyax4
	GGe4qqTzuM3jXEju2ljxaS93Bdx1mNDyiO0XdJmg==
X-Gm-Gg: AZFdTZfPdhygZqXfuuPCWJc4WLagQHtaxu3LqLao7FMurlYqcQ8eTjw60zcvZ7T1ChY
	pkfXqPgPO9+0H+kOnh8PMCgF65HWTvpDrpVTTGJJz+/nIE2bTpGbUPmWrbh/afxwhvyoUQP/JFM
	pbelGKaMOCY4yRRbusz+LvjkYaU8D+ohKj03tLiPy0MWjBegUo/Kn4vrs0Bg==
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id 5a478bee46e88-386b5660d73mr30684553eec.16.1796187148504;
        Tue, 01 Dec 2026 20:52:28 -0800 (PST)
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id
 5a478bee46e88-386b5660d73mr30684524eec.16.1796187147948; Tue, 01 Dec 2026
 20:52:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126032756.265377-2-kj2864@nyu.edu> <20261130154441.33052-1-amarkuze@redhat.com>
In-Reply-To: <20261130154441.33052-1-amarkuze@redhat.com>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Tue, 1 Dec 2026 23:52:15 -0500
X-Gm-Features: Aa3M54o8y67RHkGOg2Qn30W37kXRpipsoRhDTS0l2SDvk24Ro6dsSr2NIjOp_os
Message-ID: <CAPqbLS1tkmzA9=KvSw20iCqLJxa3+P-E0n1e2f_S94J5tDusYA@mail.gmail.com>
Subject: Re: [PATCH v4] ceph: Use unsigned types for snapshot split counts
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>,
        Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        co+408fcc361565713f@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=C7F8WgP+ c=1 sm=1 tr=0 ts=6b0fa40d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=tr4woWNwjDflhTIOjkZU:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=QzIzIrvco3pBxalm6uMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: JrXmMRvvQl5yKvMqcvn-OiYFQExTX6gb
X-Proofpoint-GUID: JrXmMRvvQl5yKvMqcvn-OiYFQExTX6gb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXwnfp8cdSul4m
 PkJtSML6iXVx16PgIsRdKsbKU0f9oiMx5x++uNUcY8gebZiEwHV0zgFnhqC4wELuwDczLqjbDSw
 tqUXayMUfN+e5t01JXpoaSOwqLNGwsk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXykAXV5R9Akps
 Yv7HNq8LSS2tDIvyuGcJwCe0ZS7ljuifVE4y3ko2jC9txQ+b9W0pBW+2Q+UybCDVuebRBwIXFCi
 PKiUA4/aea+xgj4JkLifM3nfl5EMlhEqb7jV6XjZDwRg4FM770NrMXhYqg0PP9NefbZosT5TIJJ
 0e9v8nkK2xvp/nimq8yEs1fMSlA/8ErrMjNhrEsVooguEgcLFHnEX7Eot9bSNj9apqjcoC9ayan
 EqJ1OvQvaFzDjdL3hYwwAtEJA91434geggvApgvu9tX/4Psq9xY9PkJz7P8T/S8BzBwgS9DHMa1
 JRIYPZ6NebKtKGZkRM2EPsTYnwzSs/xymGmjZDRt2Ouk8mCUCY9Aq/K7eQ0x+Jzzdn9LqmFBqMt
 iFBHPNr877g26Mm2jJPcMqGa+qFX8uzOuCqeUw035JuOPEHkXV38tGm5T46qjmggRJtcM68z78C
 7S9oFaVEvmKo52dd6RA==
X-Orig-IP: 74.125.82.200
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 spamscore=0 bulkscore=0 suspectscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020018

Hi Xiubo and Alex,

I've read through both of your suggestions and split my patch into
two. Please let me know what you think and if I am missing anything. I
also would like to ask if Xiubo can provide more detail on the ways
you test my patch, for example code you ran or commands you've used so
I could do more thorough tests so I can create more robust patches. I
appreciate the time and effort Alex and Xiubo have made to help me
improve my patches.

v5 has been proposed:
https://lore.kernel.org/all/20261202045041.130195-1-kj2864@nyu.edu/
https://lore.kernel.org/all/20261202045041.130195-2-kj2864@nyu.edu/



On Mon, Nov 30, 2026 at 10:44=E2=80=AFAM Alex Markuze <amarkuze@redhat.com>=
 wrote:
>
> Hi Kaho,
>
> Please send the unsigned split counts and array bounds checks as a
> standalone fix for stable. Check both the SPLIT and non-SPLIT paths
> without changing the existing snapshot error handling.
>
> Please keep the fencing changes separate. As Xiubo noted, when snap trace
> decoding fails during a cap IMPORT, v4 drops the blocklist attempt but
> still closes sessions from the messenger worker. The new fence worker
> also runs unmount cleanup that can free snapid mappings still held by
> live snapshot inodes.
>
> Thanks,
> Alex
>
