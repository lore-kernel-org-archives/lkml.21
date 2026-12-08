Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796773886;
	b=dgoKW7F0Q4mFPE+oXFWcgzAWEe+kEMMf2bi62YsrZGSmuGqSBmDkvLMq6b6CDKrWjWp/
	 PWL+seN1nxhRh4dHzwqSRx+XPD9S5xLkW0PlxkOGTf64LtAJeFn+VqlJaUa8snUR9893r
	 wAFhdu9lKP3kN17LKnuzNaXmlf2NQr+V1k1W+OVmqkEwhqP85oiS3xAXT/MgpAD5v4IMt
	 bjN2ymUE5HhXVS6sFscHmAy2JBmRHF5dSlhaxsxi4Lnsiul4uKeKyV69dSZWWoXaQdGjk
	 fwpyjszPSC9eZQa/3FVsaqaFwmt274YjiK2y28N3qscLk+wr13t3zWzXdM/os1d1Bmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
	b=A+DdtbEDyYGTrhz66dB4Qv1I0rKxzt0/1jk3j5AriMcsdqoUhcFrkl99RfOP1/yUe+y6
	 2+3YgFiw+hzdQey7CId0fA1Gg6B7rjXitbCFKfBOl7v7jByCZG1S56gjKFKKI6eoqSTar
	 8mxPP5L4JliayPK/BCMF3pnRRkUF9hsdxc0ln5G5BP1S3IlXbnaWqY2sV1E7BURofG0Mv
	 KHDL4KnbmWqeYYUCCAZwI309rkt7569NikdDzw13tACZ3fKCeJpfQy7bZphw8EQHdp/Bs
	 4SfMfFefTUtdbCfxD2NVV0xBCWy2qJL5uuwBLmlIMstOOjcoqtbQlCpk4PuC6yLBJxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hLxew5o3;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B43606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hLxew5o3
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so551379a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773884; cv=none;
        d=google.com; s=arc-20260327;
        b=ZV4ij63Ls+D5FAMGOhNEzty9avP9LJpOc5MSsyvG8az+k7CoP6kezXVJPvrkT2Q1ke
         rmuEyZufLTne4s9q+jaLGPJH/ph7Kw1bY4g/tCJ92Qhi+EYUjf9l0QjRBpAVEEQcjXuu
         8NtOQoMzIdG7R+FMZ+HvRnpUjpScyvkNuIi8U/o8FHUBa9pC4oP7+GVEI44w0XNIKWFb
         zMGsKf7+0oNxGZFAVAyRHFCYexg44Co8UKrJXmJwTpTIVLTQcpBYg0Ij6W3VOJ3QMEXy
         08zIA3zmVUS4QqkXDVxgHon8+QEdoO3Zju2YDwPKJNUoqo7dcXGM5Ai4lJ4hFBY24CT2
         VvDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        fh=nrj8DIpDAG0Z94zs/EFoj3ONb6GAWcKBIhdTgmdt7aU=;
        b=lsCh+RCm4P/sbk5HnFQ5ojX+aPooD0VuagX1IBbS4bJiYmvymyLFnP9f55hfbs0rdm
         TZCHLNPEtr5yPX35Ud6t4CJbQGIb+Gr0afg/dgvsEwsXdh+FAuJyJOYzHUAbRzLCbT6Y
         6w8+YhRzVl8EmcBFK6jVY9CqyFLg4QFq95mbJX1SHeH6WgoF3E3DtnjWBB0YKtY0XdYC
         l6ho2brGnrixanG5zUwTEdHxEkae64PqV77N//pFFN2o6bt8ApmXUXlGQ11amAU/YO7H
         DzNlj5vdEA/YCTBey23BckmlKlkV6OQqnSpM3bt9Vi8ZRa1aXwcXqt4He8oJtBB/jt+r
         aEPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773884; x=1797378684; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        b=hLxew5o3PbPGgKFEHKLdWf9kAPKuD3UBjf2UxxHTWOG2pvjSTcpkmZoqZ1mAQDCirK
         gky8JuVswVVBVZ/COAetmLUlYEsX6tZljB2K+uo80S5DuL6iWhj9yJeqH9eTOtZMBRng
         judX762PB6gQNUgfyfSjitWzZ9KLhNT9ibFmRi//REPh0w42iVQ5MrICltOzQN6SMQu1
         1t+RMHtDc2Y9rGoq5rZOCUlGjBDr/MlcsZtr/b4R3Pw3/h38osmuYnBPQclgJSiwe3LU
         BGS1EwD/HwPl/f1RMwZjs90rNQ4zXwxHK5j6Qe/H5osZnhLqEtCrvfnVNA/IHZAhw+oe
         4K/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773884; x=1797378684;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        b=xrcMSec+WE1WpHpdYCZgwOUyQGz8ygm6xVUG9A7R6esOtQ6TdZTjBkGUjA7rY8mcCC
         TMgzrJrHxs9CAX5dGlv6C06uOMCv0R/1zAetZhTTy6RBxjjsvx5k1Cf81rwLx/WxXoOg
         2F26fdVhzlUkRr4VgT/rKByLtz1tPW50xCTJ/eY5VEwTHfn8gPKiHFfB20nrmzT4xIZD
         OLupSuhbU6KsHJqBAGWq0f2AN1R35szC+iJlCG0AaJThWxfL2ewAhJXdRE70FAB9El+Z
         qGiBh3SUEWaOzNj6uhz0anftKytmAK8hvS36lM7E9NspGYmciG6xu9EZni8WpI9pw+or
         RGCw==
X-Forwarded-Encrypted: i=1; AL+hErEljdOUn43xkbqiJAUhgV9teSWP7lVXRsN0L7Rl3u4sx0oK9Ga/evX0rmO7leU0iwnggNj/yw0QJX+iup0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoLKWS9gcQOp7naOXcHwoof/FgtC9Dy02ryz1P/14Kud5n/diX
	4rIkh7GT0INW/P+b5di/dYVQNKbhoxKYVPUln+waAFtjadvEJ4JNHsviia3nk159Vc9CP8AX52P
	2V7pM+V6cOVwX0lhu8OuBe/x6yeYazqHAwmjDlOVZbQ==
X-Gm-Gg: AZFdTZcv8JkjHGTr5Efk5+bP3V4CtUu0a321pyeQuq2axq2kgn9K3N3vFfpyPoTbkev
	s36J+5wf4TmHMdBZ6djmuXcoEf6bPhDYPMDKk0otR5kNqqWSLpmZW4c92Q+ypjROQtvEjC0f2zo
	u31blTYTnEBjGPKEp1798oAvvJ+/IXViUH1P5eKLP7kGvbrSgmK/0ECwIMNx/1ieFcsFaT0gJ9X
	gLZTopeGr+Ju3wNvoePFaUIXkMlihHGMbn2mPV0PLccyPQ1hW6qo/smMPsXriMX+x0IFJSLMomG
	usjp64+7nSR/mhapYrhsYSas/pHnHf/5CUNYK6PuUSfCCINv4nCHE7Lf3lhzP1lO+8vuKuAOfKZ
	tW8mQt8dd0y4YVyzhzw716+N+P/28o7dG4pZ+2HswdDXBoBuZYyEpXp2foq8sACExXjGvx+PAfR
	rfw0AkOIDi+EkBREdU7XaQQXd6YXv7t0d9Q7dY3oShCOIjnDVH
X-Received: by 2002:a05:6402:90d:b0:6bd:69a:6276 with SMTP id
 4fb4d7f45d1cf-6be5d5c6379mr476115a12.0.1796773883730; Tue, 08 Dec 2026
 15:51:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:51:13 +0100
X-Gm-Features: Aa3M54r0y2xmELvCLlM4NkvEC-pltnGwmtCCbnGMpjyhwNbcv4t_BrOeW9FbH3Y
Message-ID: <CAOJNxRLhP-367sxk1uuKyP5E=uZb7wMhmmC_Wtcsppn1bUxBGA@mail.gmail.com>
Subject: Re: [PATCH 0/8] libceph: fix receiving a reply that is revoked or
 finished elsewhere
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 00:03, Alex Ainscow via B4 Relay
<devnull+aainscow.uk.ibm.com@kernel.org> wrote:
>
> These patches fix what libceph does when the message a connection is
> receiving is revoked, because its request was cancelled by a killed
> reader, aborted, timed out or sent elsewhere, and when an OSD session's
> sparse read state is reset by someone other than the connection's
> worker.

Hi Alex,

Thanks for the series and for the detailed reproduction notes.  I went
through all 8 patches and re-ran most of the reproducers independently;
the per-patch results are in my replies to each patch.

In short:

  - patches 1, 3, 4, 6 and 7: reproduced on the base and fixed by the
    series;
  - patch 3: the stale in_sr_kvec also gives KASAN-reported *writes* of
    several KiB into the freed extent array, worth saying in its commit
    message;
  - patch 5: fixes your reproducer, but the handover state on struct
    ceph_msg races with a resend to another OSD (zhuyiming's report,
    reproduced here); a fix that keeps the state on the connection is
    in my reply to zhuyiming;
  - patches 2 and 8: windows not opened here, the changes look right.

None of the runs with the whole series, on crc, legacy and secure,
slow replies included, logged a BUG, KASAN, lockdep or WARNING line or
returned wrong data.

Thanks,
- Xiubo
