Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476141;
	b=Th224E4fL4oQ7LCODDAmC5O/sMONtbHnRHPuv8VlXzEHeWxQ3KAMde974HvTRPwGiLde
	 M1o66mHlKQmtseY3oOVQzt2fsGxe9ayQJfGYt2lzvyolYwQm5UkHYkfNqYo520FuL7H/j
	 h4HJMjhk3qvdRPmsqcePuemEXyd3Qu59ZFnq/5a1nhKVUkteZxXhgAYITDdzAlgA+7oEx
	 ZM85CWQy/KNqNh1qzSfIUqGlyDvGby6Xo2PMnp7cWzSFSXN/jvu+3tYfLEpMfVksYNXCC
	 H1MCnd/0r9jaZx5m1kJ5lPGXwsxpgoAPyGewW59jzKJ7v+Xv9ZZMnu5W04Em8eAPAvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
	b=qsywQxp3//KgtD8RcMW41yIRrYbNy3y96o2Rz7pZ35NiCH8oQUNGhh/yWi8SfResFWEi
	 WuGfzsvObhC/snhtUR6hZUI76woeagxPHnFGYjawfJtXwntbGY4tvflyKW2W6VkoxwJV7
	 w1utmaQHKRvQNUe699Gdy7aFFOXaIJxrOSrqmHeAlFLUjzL8NdX0rm2D7H1D2gHDAib41
	 Aa6WL+U7k338RCscHdrGIQpLxTK1DsEsQeENXeBjhoy1ZoGQsypQuo/nYHbRBHTtQVVCq
	 aK4HG7NBZcS4Raq2qLEUjCFZvTWIOjezbtHCN0w5xjtXFtu6oSyoxFtsJEVLkz3wONg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=px0vNEIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66414606A696
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66414606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=px0vNEIE
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b51871c5c4so22342567b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476140; cv=none;
        d=google.com; s=arc-20260327;
        b=rQdzWAVY2mHBcwCPmAO61qV5RQpcDqkNAHzSQJrJPAI9DnYycdYRRx9ozm6/EsurXh
         21+1GFwa2BIh+UBjUjgdRGVYEsdJLChb9i8iQUB7BYRNcmxrNedMyqNjDcaZUjq0lG7V
         lntkn1fLl1QrQ+r1mrXyR5bLuk+SSBSD+L4b9+XhCXurtNM2XWV5vcRf2feTNc9EQSig
         K+6NFNk/Hk58rWxQVRPyFMqKhUhsh8/hLk2ty/vBpthmplH3KjAHKuD57upHDBzSqtAe
         1a80OQEBjVymjK1tu8VfygDq8EH2dfEZFBhLgbcBMz53SLrvwb9Afxa8gF3Q4gT/4usk
         KG6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        fh=7lGiD7W/9tD08cQgfc2XnvAnKaKIMQG9rsi9MDynA3A=;
        b=hapVCkkseI9Dci7y62ZuULJ6pvyYY4QcLnLa/BJkfy5RVDc0fl3flQH4rPEZfmlpKC
         bnHAtdMQKitPhaZuKtFJ9d2Vdio2F47Do/ss32FgAr2agjx56KV3hM6jvuaXup+5FaE/
         JaUD0Co3OicUZcK/rjOCFo7XqC+fjRbJt0ZGDSIE5dnsg3Fc2+RLhucQFm16n3LqKJd3
         cGYAH/zufXJ08R8A7dWFVGZu6uH6jbJDtZ9uatNmcQbw75ItGdWevPZXL2nERoS5vZNW
         DkhFJpXIEM7KmhOzy4PMuNXhDp3hEbprHP1vMtXxNHDtatqukW0zhDUnaYKELDBhdD0E
         Itsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476140; x=1797080940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        b=px0vNEIEyQqss1RwBAZ15vFLqwN2jD79pA6JYXYaZeEToCd8BcFwOEoHDxoXzmWJFk
         QaVNsMS8i12YAZYPLmAQdLlVdiAPFNqk5qwTIXXOoQiXehII5U4IRXUhY3IUK2GcQg29
         CqriZQDxXAP5F/b5L09atjy4VM3r1FRqcq92cI+KQlFaUpETCISj7ADOyEEI9KOSM7ww
         UuxDvVbdpQ+UY/uQKNbDj/A2t8pYiHd7a2TPYfM7BMSdH1z1CLZpOIIqRyzQ+PGGciZR
         JgoiSRRe4K2dFwj6U9ntvLRuMES+w5TpcQJvaU9U9nS/630jEC+yvCSAc6XysF+gfpSR
         D9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476140; x=1797080940;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        b=CwOpmN3fwhip9LG0az5qkn7n0H74xg6XdWvVVPjKE0tKDQo2uZ+Vro/53PhP8lnfoc
         6F98pqpNym9Q6exc0tbUEuK1ZcYQVovSYTUq6H4+XN9bSDs9rkSbxKX5NMO434CKI01g
         yX0RWyLAz8gZtGqNtcWYdBImS6goKmbuIVzdCRpKtnUcti8ZsIRINHjk7+ISTs8J015J
         PGGrDRcoujLl5+xwtybm+DomNzrIuWLhdD3B2RjAHmWrVKeMzQEDEBnZZUBsgbSoL+hS
         3VQqecWQ7P0tAc934jI6xRzA7iLcYs+15oYHPIeMCgdHI4vewQIz/YiLXIYyjTHtM96+
         NJnw==
X-Forwarded-Encrypted: i=1; AL+hErEAQNiJbi6FGOiD30VxKX+07uy7YFLpKpYutt1OIApHY20TsT3Nh8oq/u8uxQPeOODqbA+AjjcB6vm3WTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX4da5iyRwzWbXSZd9hg9hJZhwnr9pg91JaU8zSQXDMRR6t0tI
	2u4gta3NdA3CuXCke2VgFnDzpyMmfd2+dofq0I4Uk6n+kHFXiTKK7FDphumDN/DwMTY4Zsb15Jw
	N7w8VejwJEzCrgnLzdxz8qO4vhBvPQ5g=
X-Gm-Gg: AZFdTZeu/a6U+TW4l9TVJLr9Sj57d0bctCHYsnlo1YJc9ey+Qv4r2gervHH2/6hOz5N
	dqLDIbJpOo8tC8iOW7DwbD0+YG776Ask82NMBdKQlc9fbDt2M7OfheL5wxc+GcIeRkk9D3hbt4e
	yKDXbWoyxNrNTc08gVwy92ENqS2XdlBw3qHcPPnXChubTzhHD11fXMLBGLyPKHVBeqH54VXE6Sj
	VF9s+4rP8VnlCmagPjjT9u3Ie1v0XSX+YC5VP/ZEyqD98d8snjSGvi03ygq6wC/+XsGwuCf24RK
	THgyNcP66S+1XAaGeKDwHOEeIVtCoy5xbLeqeMYVZ9Zh9a+bj9RhMDpIHppoF5GRe82EFRt7GtL
	noqGcbONveMnn/YY2MqyvjD0OpGBnAjjSSv8HMfO5xt2Hz6Laou/oVU1SG1147ltIiw==
X-Received: by 2002:a05:690e:4813:b0:67e:a188:101a with SMTP id
 956f58d0204a3-67ece08751dmr2546322d50.54.1796476140299; Sat, 05 Dec 2026
 05:09:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com>
 <179633199559.40644.16064698474384532671@jamessawyer.co.uk> <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
In-Reply-To: <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
From: Michael Bommarito <michael.bommarito@gmail.com>
Date: Sat, 5 Dec 2026 08:08:48 -0500
X-Gm-Features: Aa3M54rOsC1YdskKJz3iSZDyUbTWEJe3a1kqKJVvuo9GXFjcbrVcuSK0NktVBoE
Message-ID: <CAJJ9bXz-TWbBu2jFgneSb0VuHS1CsfyNJXG4JH_7nGHB7N25Zw@mail.gmail.com>
Subject: Re: [PATCH] ceph: bound num_split_inos and num_split_realms in ceph_handle_snap()
To: James Sawyer <jamessawyer@outlook.com>
Cc: Viacheslav Dubeyko <Slava.Dubeyko@ibm.com>, "slava@dubeyko.com" <slava@dubeyko.com>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

> IIRC, the question is mostly about what Slava wants to do.  You're
> welcome to submit and take the bug, I submitted enough already this
> year :)

Upon reply, I see that Slava's IBM address is now deadlettered.  So
maybe the question for Slava is whether someone else at IBM should
answer.

Thanks,
Mike
