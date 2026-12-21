Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860523;
	b=T98eH5U8gHc3nZ8qf8K9SCTPM7i9oFlrvDwAw+H4bFZi5TCrjwkuKp7j3JjiTiRlA4MA
	 Aukk+M1FLzZ3Fo31DErxkyTdg+htjcQsZwvtRh8BIONIE2S8KZPDxZUxk1vFdUaCglVT3
	 Jcs2MdE9cta9rqiA3S/9D0QDIkQTKGx90RVZpulf1x/DQzSthq7fCeDIC5hrLeumbzDBm
	 +brUpqDXCAfRObnp2VlP0yRMzneox4gKa73bdbK72OwZiAJpmad0ipYvLc2qxildHCohO
	 BZOFb6kf/Q2kLUOGnKoiynJqpCzItBL61xAdgg0VH2Cv81Smlfsym0X6mmO864wY63w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
	b=hZmvwZ/wzhUfRIVAVYNtMqg7vmTNZuraTpyuh7u/0W/zFL7/loRNEocAAIehRofLAvA4
	 ZLgR4L8J4OF4UVLn7qDRNGf1s2QkBakuO+pk/FY6QoFWUNRgHdH6H8zY01O6oNK+JgmAj
	 9DM5jnPrtojLs7y80YI2/OajzVyF1mhe5RFT/s7ee22lq/Ny7Wc1ZT3Bu4iVuBbIj6XhV
	 s9tKbEN/75PbvRcJRhWvze4DBq0I0JGaci5UH9/ds6J5vxSWVLvgH9mIr5T4DJBqvs8kv
	 XL2Le0+mDNWCz3HpiibGVaQ1s9C10aGhcY6WbWleWFc2Y2Je7Zronmb0D99ckVDPZ/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbb4b7Ez;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1197F606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1197F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbb4b7Ez
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952a565e2b2so62915085a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860522; cv=none;
        d=google.com; s=arc-20260327;
        b=OiTKBpRe0fwfhCloGFTgj+PXvbiJi4gWJTGDt2qV7TKsRbN4yecol3GJhCGok5F/sJ
         Hmz27TS2hp9bRM3+NQYv5gzPBF1AMpcT4gE2FVs3CnybEJOmKT1hIgghaI/G1KRrI5kB
         yecr5wpOCPF7ACoTtaRp/yEceFewE5sZTFRMONDSeGA32ekSIiwx24XzUtNPXKW7g4yF
         C6Fcz9pwWL7I7QM7B/VGHz0bANfXRrJazuviybRjZwRsYyE4PbZ2+gOP2sj/ZSsQnx6+
         iLcCzUZAJAjEXbQyA+3r8wnE4EIXhE9tFKg8i8nFa1kbdVzyP4mPbHnJVOqqiwgSE+EM
         w3yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        fh=0KswZEmSegdNYmcjExO7EkNdSk5ystTYNGwOqcZOlJo=;
        b=qUK3wp9C/Jxp2Rs0NIJP4wniYciou2qe7PP1fZB0qn1J6HqMCwudRQ2hyahM5RVahT
         TuJrkwY54bARQQFHYBdeojA89MknQlSXdH5txWuCt5/InzYbXOCPuyi7bZaKSq2i/II4
         fkF0EOqzBgM+Y/if5Kti+5sT59KSXyQdnDCDR5ySAGU3TDk4/XaI2W8NSqRq9C0BO0gc
         3lfHNO62/jZsTPajh3ZNboAIRR1eIVfAUAC5ub05sbpEyPFm1tP6TbeLzCTi9o5Jpggz
         +ixMNcF77L92+PWA5vu7NRPnqZSoE/UIMH6GL+ELR18HD5q3s3P+Uwr6wgql+RYMH8zy
         Yzmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860522; x=1798465322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        b=gbb4b7EzN4m/RAhwZHuxPnxDPLvzjn7tCeOgnf9d8Hh9oeEN6fINSE1AGIftbi+J5+
         kqwehVAlgLojOjyiELGfwXEVjFKKfZgHW+o5CM9iCaddLx8+Isbts8jJdkwx+KYmRkjE
         6oCeUk2QYM0NjWre7Lb6B4XCIC5Q7gK+uy/vDlum4b91so/z8oJBU7zVE1fgU1TuEmly
         yp6gIIYAlofKAxvseUx/0D93D7QCOrVzl8a4D4Hut9mOmHINobCjAO+bBGAXX99dy9Mk
         5KFHmoypt5sol/rbHeQ4fz4sUVN+w6l5DDxq75LXblvmGsYOoaHwEGIJ9er4kGm82hRt
         c9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860522; x=1798465322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        b=HOIAAg1UoJ5vN4WktjTkDfg+8TTtEXFKtgf/no8yp99cza4Dl3xvYIiMBbJ6T5DUxh
         PkBKtDe24sGVOQrUUk4+y/BSzs6AdWOSe16KyHtT1MPbg3n0lB5/yazYsuM9XBYfOyxW
         wlMSQWSwtux/mo6tSQNIqSNOOFRgJlTDBJVU+vT23rtvt3fHgRMH/Lye4ZcHPS0WFXpI
         E5W5GRWfaZ2duVdmZbBLMvNYILBH2UDreYoblPOVkEFTXHQT8LFXwusyq6dEuSXuRaV7
         uOH3yFDyL0AM5djjb9SkUFufoxkCxK4PORs3u0X33mxjnIBQdQKpOjF48td1dloQ6nuG
         bJoQ==
X-Forwarded-Encrypted: i=1; AL+hErE7fZSHghBFUILIh/975QdaxEOXmxd4Zzy+YwF8XRB23kZtEPb0h4tlQwUbwMaPKChN6rui/10G7JoWVzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJHYGSK0NcoWfFQ4PDHuSYWSqqR31rQIlR5XCF/OF6PoxUontv
	3t6aYgmyQIxiGWl0RNGJ8P+dBhYwMSJLUL+TyDdtsYPK8k+AZh4fTSodNgorESihIVrGvBFzID3
	Vlei97Xl9rCzAX5qTbNIEFbv3GM8xSu0=
X-Gm-Gg: AZFdTZfaPl4/vRmAnsFTUago56BI9PLrFwPwxFK6nwr/VM4LBCS9lecTQdyYDtWeKk9
	htg+DISxW+XEWbhzP+k9Dy6iqdva96Ma2LtwZy4TFLdwTiC147KogH8DJgrdn7aeRGNhzNw1MnH
	/D3k5xh2j5qayvDwkPtsWkedHU4HwBvPVcf8u4PKdu6du8B6rBbcKc/p/X1MOCWunhHMtlIqJQ+
	ZgNiWbBie6lc+kpXplaoC/ct0em+Q+45OvzDBRl7phiibShQn0J+TxT86z17KaTTihPmw1wYpet
	C73I96fykwvXlF5cl499eQ3yiHj4gWP4+9Y2/CWvJYrufwXE+vdSb2IRQGj6EB1KA7Ll/yQGlUk
	57qt8ZticF+KeYPYus9jorIKGfElIkfWz0d37UvX5MqdVBStJiB3jXMQrMCtwYjuDCV396h14lW
	eRRFRVXXv6iN0oCQ==
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id
 af79cd13be357-951d9cb373amr1270125785a.8.1797860521785; Mon, 21 Dec 2026
 05:42:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-kernel-fix-atomisp-remove-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com>
 <aykb7183Iea3GYBf@ashevche-desk.local>
In-Reply-To: <aykb7183Iea3GYBf@ashevche-desk.local>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 14:41:48 +0100
X-Gm-Features: Aa3M54pR4r4EVfGatzEapKnI9nxe86id_UvG4F06crdUaY8s_oNaSYq6lqDnHeg
Message-ID: <CACm3iL27Zf5A5JtoJ4Pu-GLeuHD-aBk-NwEv6NQMy5TGU9VL4A@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: remove unnecessary return statements
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review!

No, it does not cover the entire driver yet. I kept the first patch
smaller to make it easier to review.

I can drop the file list from the commit message and send a v2 covering
the rest of the driver (or send it as a follow-up patch), whichever you
prefer.

On Mon, 21 Dec 2026 at 13:30, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Mon, Dec 21, 2026 at 01:06:03PM +0100, Jessica H=C3=B6ck via B4 Relay =
wrote:
> >
> > Remove redundant return statements at the end of void functions in
> > frame.c, event_fifo_private.h and pci/hive_isp_css_common/host/.
>
> No need to list the files. Does this patch cover the entire driver?
> If not, why not?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
