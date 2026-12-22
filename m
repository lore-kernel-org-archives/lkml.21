Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960505;
	b=kqtIVav0JELTL0bKhLGzhTz1Qu4KelIoUQi7r7C/SfkSsJSFT9N2Pdbi1Q3p543c2ZVK
	 KInNQXOFU9mcWJwJqzdJ2UT9bNbcvH/dNUW4LWCTgZAeojV/siaFDtD4n7rM9kMoa4Kf1
	 sV6qjBDNTnbd++sfjORB9GFii569wjtx3aoCx3gklFNnFq4o+IW2BBT9OaXSS7rjX0DcR
	 /AQaPhmeeiWBe4K8a0VE0Zu1aEHETQ4Q5/z79xpeMiD0RPxt1V/1bP0VoZm0YKyZcyShN
	 fiLvUhj0rwpO/l20sbclGQDNNpAE5UoV5Jn51yjlnAX1ZcHwUcIjUTaAiVUyeQL5+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
	b=m7u45/UlE5f15OOwr/2kNp6V2fVi+94kh8A8EKkFtPbAnt+cuKKdMHfHCokNTuFjF6x9
	 HiWiv93/LbMmuCZhMUiusnpZJgzjfsnyBTYCRxHFtafjoDrsgA1Ui/VPEmspTUY6dbwyU
	 psXEzXWr4Tep2ZMclQivEJDO5pm96oRHamS+clX6FAnsRouZEWwsiJfh5WCZIDPSAd+PE
	 R4VU12DCjcgpX6XTSNTbWRv7Oc/W0o7s0GbwwUZ7iQZ0Vrs2U//Wt18VaaWKbFp31EiFT
	 XrB3M5Ccd48pQFYfkjAyXQhss/bLi5F1ZFG+AQLnaIMnmmtRZyeOiojKho+0p2jb0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWKUwi3C;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD69606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD69606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWKUwi3C
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so7710765e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960503; x=1798565303; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
        b=gWKUwi3CAUypvQWzvyMJ97tan3UNUcIBr5FU4IhcFndKJue/gwvxRtzs/j1km1XA43
         y7UcKsIuYSXEbvwQinZTS2aC2sgzSEzEP/EvaSHd1nkDwcVES4cV5Iv+b/54zEM8Jr7o
         wBGyI1rvzyyjGZKiY6TA+IHNIEEhAESaYi5cJW9xTbLLZsQea2uB/fA6fCiT660QI0zF
         VDjUnn7ftyGiANi46dWz3yrvB4fspdR1YTZy44BguQAJCkGsYOUz9CD88Gp9WxiRDQfv
         JTzOmg4SQWxguSobC5IEskagN1ZBXEZxOb2vvU5BIghPTQYIRddDVKCW8Y+9KHI2oCkO
         ZiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960503; x=1798565303;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
        b=OnnUGNYwYjsnepbBf//F/mPYYOpBdxDm8wa5dwJiNg1kCsSvD4BOA00EqKp0ITp4hc
         QR8lKYj3zI5BFiVGJEtcAKtmb4t3lY4OcnFCYua70xEOxa2NE4k2BhbYNTnMO18FmYH2
         ADsQiZUEGi4GF8XAsUDXqlGxu2Wt2Di9eGckaPuMbxA1mt/Rt6/0t5mM1YKODFp17THD
         229waJp+LTZqZJcggHO/PF2VCpr/3DwPh5C5xtmVioq7Nvaro4ccnhfHgVeDDWyMdkBc
         31+sY2O8OZCIxTKfdCICn2Wi0iYHPzXHyVvigJS8ZS+VpMhJAHov9e2zjd6PN+e/RTcU
         ia7A==
X-Forwarded-Encrypted: i=1; AL+hErEe8ZPN0M3XQR202IYVrh/h3UXrXgK2jFWvhscH9+bt5Z1d6RnGGJLu2C5pYYSE2xWOie5w0rlCT52M1H8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMwYH9E3Xo4Pa2N/OtCtQmDUk6I4OXjA+4K62lC4qXYbsI/r5O
	MLp9T4xooIG55VgyqMJ+XwvBYX0bcWzEPtpcNM/7bu+PQcfKqJhFCcah
X-Gm-Gg: AZFdTZc3MOJzieRZaAFXiPgMG9XzS6I5SSAVTf/oJ+8hZx6aCzbXSMyIfoi/qhsZL1G
	wXgwMJqDDOxEvPYX/+u4RboR0Dv0Q2Fb2k1GgIknfKc0z0fQbvk3pMnUIYh1wlSTvPUs9yguSdf
	YlmIhjrOQu0IRTwwDnPAhpANKsbY7fj1n3YLWRKLI0yXaoJQ8h517LQoM9mfMHS48JMYBZkm+7K
	WKN5VRvDObwpYbau3nWobfw7NuRyiJrUtKdt7ZeKfr5SiclkxVu/Wb5pINHwazEXqz6i60BLgRa
	2MuqVopVdna/tFh9FkvNJwoWVviPZV60z79DkTYaJ7e+urj4ISlhNfba/h+oIUHfNatV3VgDo/O
	Bd0QGtg6iOUMAFPdVO+BTdMRsuOCL3yzKFIf+r4uc57TWgFtscdyUeBi30nUUMGVxnPp9Sq2dA1
	sWRbmS4yv4mlFZGqrud/QrBYlN9zjy/f416ubHdexJ35T3lgNf0zk0b/5zW9q321TU2p4CB9BWO
	hqhHxC0eT+/hg/1oE4sNwfzB3em0Q7o/J+0BxAimN+E5VRXcSbOGd6nYZ/yY3l96bouC3H7t6Fk
	z9STY0UPR9mX/WhooKUySHFJ6OK6IvEI+iaUs4Q2zmp5ViaTj2YpPVpc3zmt+0UbbErscEwByvv
	A
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr48079935e9.32.1797960503051;
        Tue, 22 Dec 2026 09:28:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm302942475e9.3.2026.12.22.09.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:28:22 -0800 (PST)
Date: Tue, 22 Dec 2026 18:28:21 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 27/27] selftests/landlock: Use EXPECT for checks that
 later steps do not need
Message-ID: <20261222.e3009204bd4e@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-27-c52f23f7ce33@gmail.com>
 <20261204.eeMug8mohJah@digikod.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.eeMug8mohJah@digikod.net>

On Fri, Dec 04, 2026 at 06:08:21PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:13PM +0100, Günther Noack wrote:
> > @@ -7047,13 +7047,13 @@ TEST_F_FORK(layout2_overlay, same_content_different_file)
> >  	 * through the merge point is still allowed.
> >  	 */
> >  	for_each_path(merge_base_files, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
> >  	}
> >  	for_each_path(merge_base_directories, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
> >  	}
> >  	for_each_path(merge_sub_files, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
> 
> Could you leave the first two O_RDWR loops as ASSERTs? Those opens copy
> up lower files, and the next phase needs the files in the upper layer.
> 
> In test_layering_does_not_break_refer(), the second rename moves the file
> back. It should only run if the first rename succeeded.
> 
> This should be justified in comments (same as for my other reviews).

Done.

–Günther
