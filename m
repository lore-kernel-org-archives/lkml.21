Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259011;
	b=PtH09xk16EH9NJp+JCBxHwOKgwTlr3vy7+aMKfDEWkVHjU5Z3g9PTnH3PFCW1WuCwQ/4
	 7V2xRD1oOjQERSTf8sVTm5bmVOzpEf3DixwrXnOZfy2fkxEBnjF9JARD1BGoDLUg51jTK
	 w3eET3n1IHG6op5odkdXlp6o8gVM77eF34LgpmHGO1NZkKRkq7E+W/zcjqlSkrT3LaSQF
	 i5BGfvTBbcKLnoV07v4MbXhhG74PkJ2TEhcR/4kufWg4QdU3T4XZTLUZQ0CXb9cuF4Gw6
	 u73yWlSe8GvLFBhEaSyiFeTdvJUGRcqOEnNDZzphQlSDss1BePucUpNonasmQ2g88WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259011;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
	b=Km8SeMAYySUuIvWluKTFfCb8Oam7TzspFVn/AaXd+kDktBrGS0pUW6Th/NUICLOO/ijL
	 UksmrpGWn4CJDzeg7GV6jYY88lDRjRwxOLghiryUaCbsgPEcquNoioImMEzuE9RJk3aZL
	 7PiUOMrbgckGCfbhDKtvXdom6BV8zLrL4s4E+x7BtX6y8SeBO3t4/R4nZXvmaRBbZvunm
	 +E4zH5TslLlGbgmh+UwXUyIjTNQse4mRBjQAOLAogPCCg7fPeLXn9ZPO/J5p0BNrJ9oGa
	 viNDwogacEsELe6I8OmXkmL2BTZWsd0qmAXEg3jgx7/bFqVTOJTF+PtzQ8YK5IaTabA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hiInwnvk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=l6yEgyla;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBBA606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBBA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hiInwnvk;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=l6yEgyla
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797259010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
	b=hiInwnvkhrpYT4mL3wsiqTHe2XBJzA//wBqfYorYT+NnMLXLynCSY87ikoT1qkGczOdzp1
	Uzl+ScjiuB567hyROsPTJp/+KrG/s9w1N6XOaaQOg7gU6uEn7GQwLfG1T4z8G6wdNwK8rS
	IOm1upeynrvKM7gckIM3b8wT+hyuIro=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-257-GssH0ZH1Pgymjyx1BlBVJg-1; Mon, 14 Dec 2026 14:36:46 +0000
X-MC-Unique: GssH0ZH1Pgymjyx1BlBVJg-1
X-Mimecast-MFC-AGG-ID: GssH0ZH1Pgymjyx1BlBVJg_1797259006
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0558afebeso3846360b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:36:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259005; cv=none;
        d=google.com; s=arc-20260327;
        b=s/AD3USmD53EhxcJBJTbjAQlAMqfeJJ0Pw89/ctEqKhamgoYXrMaETaSUHzJp2RCLu
         Ax0zBSoFdfOAFwDfuxQ7pll3CYKt4+AMdnCTD7kUqa0l/fu3pDGXTBml2B5WJ5+ERCAv
         Q2G/Ys0GhHQIWgg4SH/pI6cL1dk3z62QR6f8BSSGqWEySZnIjJ4S/G5ai3GXYCZFSyXr
         fSCE+5tZCI8b4WTVdxPh6RIbS47eLTXRbS3lFNR/Q46m27nYZkISLWRlnfrsphqXLjHW
         fXus0UrZUnP4/I5AeWzEp1Zgz8SK/1JbbHDlgl6x5NbGniECFKDrwl5CaqkFUIXdD94s
         FAAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
        fh=6tuHwkKdScRhaabPDEiZGX7GikBIYBzLiowm/xATZc0=;
        b=FrBi8I/AadKmGELuJflByPOIYswPqk5YbIRNdmcQuobo5wiwj4swZjDK7J7nHR4zVE
         W36LJ8PhjcDyjrgv2dWKar0DqGgvO7H5xWCr3YylScAFPX5Hq8QZJHy/US7rD/bOO77g
         gXlPY2w6bg2KjGDTnolFNXcme0krfEmw2kCnPP5e8F7C5Imk9PI27gn2edTZjZ9efSoL
         JLOnms2XnpDiKZ+OivSbyYTg/jN8KdzYYSUNxz0fRHPV1nPjGyIQqQ9Wop5I/2BkHOxt
         wQNbby4MQwPhkKijQGM6uR7LTunxwJQB/6krpLc9TbSJEljSHoEa4KXL18CI7IRNXx1f
         6n+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797259005; x=1797863805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
        b=l6yEgylaogHl2awKU+smWK4HV9ypjr7NwqdAIRWtXLgykP5KsQpraSPkphux3BuAO4
         5XMq9oYB1ddbGDvwsqB7Cgyc2WYF7lzbyrm9iYnHe17/LmyxA2GJNjjimRqSZWeVmMBA
         1bTM0/bSXVCBLf503yaZEHDFif/WN0GCEduPbW4ND93db6bTCJ+47nWkiAOr/mmpZh/g
         5uATGKI6A9pdeWNH15GQkV83DBJV7KtTm5QO5VH8WbBh/1yN6O0nG5yIZBtvc4JKm4a5
         J2+Fzo2f0B5nrlT11Wb+Q3w5w9Tc9+nq9iYZiOzPUyU4rXkXW3EAMhbmNrSxVUZQCEFt
         o4yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259005; x=1797863805;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iuhpwaQBWSigW5MwWef87uIuM7ScWjVcfWdI8j1DPtc=;
        b=nYmUzS2TXfhUr+hrhOvJcA/aJIlkWJNDRks9TKC98D+6VSwfKkuQQ05CelTFSxZNz6
         CndJ5EwYJPTYFKpErBKF5yHlqj2TR1fFB5O0jyDIshRU4Av0H0KUHmWBbT8NsC/3l5jr
         ejMZZrRUoUSW9+K+Inw7QxXqYC4gRMK9YpoXnScw8rURsfZ861jHhV0sHigkFnjcqD9s
         EFNk1JYE6w0i4FepA9jaWT5j6tYrNeOFwcmroKVw6ePj8r4CwhORqIkeNRCIAEBEi+ko
         iv9HjzBJCDMAtZm1womdOgQeQgVtrCYLedUYA40xOis8jnOQj4r06Va3vJfEQIcydmZO
         Fz8Q==
X-Forwarded-Encrypted: i=1; AL+hErGIGWy1Ha939++BDSu3VPRxW1P+3K4ECObUuNaCqo8pQdkJ7MTnNJUH5/twx/6KfBSptnpAH0M2eZ+Qt+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfN4cAEQm/XFmBLGVY1jqx+jrvXaUhtn5KdZuo7kZAccEQ9tO9
	VtegRdgegieha0Zk0QZsOVXjuWyBqyShlGsg3Kwp446lBwTYcbFSHynsJSJsNluexJsqlX8JIXk
	XbdqwgDlsd0nnkcObNCXVSM0pfgu456aKVBBOLTC2dl7ADFyzgLO/FpWCnfMQ4aWy6AzAkkixPJ
	StvwrvUihiLJZK2cqAYfS5ymkCgP+cknHUZYFR3SCV
X-Gm-Gg: AZFdTZexmLmdGt7nyOV+JVwW59a6jgsPA2xxJTEqiKXnkAFZLP34Vq/l8Uy/+3sPVBS
	TiXhLC33OhgTR6/Q59rQQE/m7GH7fdmmD6xr0JFKr2KFMSQaRf8PPRtKsrwnz1MEJsYdvMKlDSq
	EWD9Gyy9wVneCzflFKbXZLnFztjPjEnOhLfoKUGaYW11g6Lynf+1upb0o8VoAsK+AjFFVx7sqry
	+e5KHbba05ZoIOpNWFNFZcbig==
X-Received: by 2002:a05:6a00:1d98:b0:89a:19ae:10e9 with SMTP id d2e1a72fcca58-8e9e9cf8257mr4259190b3a.38.1797259005416;
        Mon, 14 Dec 2026 06:36:45 -0800 (PST)
X-Received: by 2002:a05:6a00:1d98:b0:89a:19ae:10e9 with SMTP id
 d2e1a72fcca58-8e9e9cf8257mr4259173b3a.38.1797259004950; Mon, 14 Dec 2026
 06:36:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211125813.1140637-1-tglozar@redhat.com> <20261211102346.6101d5ae@gandalf.local.home>
In-Reply-To: <20261211102346.6101d5ae@gandalf.local.home>
From: Tomas Glozar <tglozar@redhat.com>
Date: Mon, 14 Dec 2026 15:36:33 +0100
X-Gm-Features: Aa3M54r62rMO3PcfpUguwVnycX2_B_D9VwKOF20Q5ce6ZhWFNKBg7bh21Ghdhzg
Message-ID: <CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
Subject: Re: [GIT PULL] RTLA changes for 7.5
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Daniel Wagner <wagi@monom.org>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steve,

On Fri, Dec 11, 2026 at 4:24=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Fri, 11 Dec 2026 13:58:13 +0100
> Tomas Glozar <tglozar@redhat.com> wrote:
>
> > Steven,
> >
> > The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507c=
e364:
> >
> >   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
> >
> > are available in the Git repository at:
> >
> >   https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/linux.git tag=
s/rtla-v7.5
> >
> > for you to fetch changes up to a3b0ecd75b4be7f21b68b1f87a8a856a361b701c=
:
> >
> >   rtla/tests: Test reset of osnoise stop tracing options (2026-12-10 16=
:27:43 +0100)
>
> Hi Tomas,
>
> Slightly off topic from this pull request, but I tried running the tests =
on
> my debian test machine and got this:
>
>  ~# make test
>

Note that the Makefile target is named "unit-tests" as written in the
readme [1].

[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree=
/tools/tracing/rtla/README.txt#n67

> Auto-detecting system features:
> ...                           libtraceevent: [ on  ]
> ...                              libtracefs: [ on  ]
> ...                             libcpupower: [ on  ]
> ...                                libcheck: [ OFF ]
> ...                                  libbpf: [ on  ]
> ...                         clang-bpf-co-re: [ on  ]
> ...                       bpftool-skeletons: [ on  ]
>
> libcheck is missing, building without unit tests support.
> Please install check-devel/check
> make: *** No rule to make target 'test'.  Stop.
>
>  ~# apt-get install check
> Reading package lists... Done
> Building dependency tree... Done
> Reading state information... Done
> check is already the newest version (0.15.2-3+b1).
> 0 upgraded, 0 newly installed, 0 to remove and 1215 not upgraded.
>
>
> I have check installed but it looks like it's not finding it. Did I do so=
mething wrong?
>

The feature test [2] needs "check.h" in the include path and to link
correctly against libcheck.so. You can check where it fails like this:

root@417a4004a6ce:/linux-7.4-rc6/tools/tracing/rtla# cat
feature/test-libcheck.make.output

In a Ubuntu 26.04 container, I get the following:

/usr/bin/x86_64-linux-gnu-ld.bfd:
/usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check=
.o):
in function `tcase_create':
(.text+0x1c6): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x1d9): undefined reference to `fl=
oor'
/usr/bin/x86_64-linux-gnu-ld.bfd:
/usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check=
.o):
in function `tcase_set_timeout':
(.text+0x6ba): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x6cd): undefined reference to `fl=
oor'
collect2: error: ld returned 1 exit status

libm seems to be missing during linking, somehow, on Ubuntu only; on
Fedora, this is not an issue for some reason, for example, the rtla-ci
script builds unit tests without issue on both Fedora and CentOS
Stream containers [3].

[2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree=
/tools/build/feature/test-libcheck.c
[3] https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/rtla-ci.git/tre=
e/run.sh

> -- Steve
>

Tomas
