Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133601;
	b=Hmt3+yuOwPoB4BB9wEHC3SokE6NKHyOXKyc1+aOU/pUzop9gJfd8PS67Ej8tgnWGF+Tg
	 sjcWJELpBkk0Q+/v392IYR0PYfKZiriSr/oOqOhIrgkkQ8pR1zB9jQDZ+vFKspx6kdoUM
	 QWroWMPbGduNFLnHPAXCOFoM0lJ8/qxEnYEGCULCgZNZ6nxXfRWACMIasltYQd2DlX+5D
	 CcemLQyY00RIfGxUibQR1xgk1aLOUO0kvGHqRUJ6/BY35dyGolNHDlWB45RGfsa5L5G+E
	 4YaBNyVvt4/3GS7GrXBosTcS+AR6NU3T/AtBLYbvQzwUL2IqxYsxyhLqQofsbLbmxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133601;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=XsNY3wCr8T4vlwYYw1QbEMAQNcNf7Ac/go2uvWi6MI8=;
	b=Wd2rA1D+Bj/78wqUjbhZKCVbwXD14sTL58reaecmNFuc7h/iakYC+mYEmn7erXkcjQtv
	 4UFPLlzRBEY4xpqoDWBeJgpS1jge5w7GUKyxBMxHGu1wkamYo2gIXQaIZld26WClbmI/8
	 DQH5Tk7VordfGkLkPPYhTH792FB0pcy0TL8ywMYVc41NuG3rIpcKdBDZ909SOR+MrujuB
	 DTqtZ2zrwHe2Fx07KBhaOdZncTddMaTZnMEL5wKiMEuPvSt7X1XOHuPiK1y0YEuuI83um
	 PtD2QGEnXKBbNv3agFRsa+mixvMS40X7Sp5Sq7jA95hcStxbCKyJyOlZEVK06mqF+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="JsHh/d26";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y8svGKCg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DF6606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JsHh/d26;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y8svGKCg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796133599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XsNY3wCr8T4vlwYYw1QbEMAQNcNf7Ac/go2uvWi6MI8=;
	b=JsHh/d26fQS7uaf4B6eQ+0zn6IF6iQrUigHrkZ89ndKPun1F0B5g82P8qUlKg63n/sHr8j
	oNgs1JYGjdVPLkGDW209nT3gKN7VVJzcQt/w88IpqQBKa44yeezSZwbf5rWNAUjGVfwA8l
	1xtYqDHLOJ0rNyn7ARuSU0ukuGcy7Ys=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-Ifep60EoNqib6Xv_FZQwzg-1; Tue, 1 Dec 2026 13:59:57 +0000
X-MC-Unique: Ifep60EoNqib6Xv_FZQwzg-1
X-Mimecast-MFC-AGG-ID: Ifep60EoNqib6Xv_FZQwzg_1796133597
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so96435195e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796133596; x=1796738396; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsNY3wCr8T4vlwYYw1QbEMAQNcNf7Ac/go2uvWi6MI8=;
        b=Y8svGKCgaufyWRPAZGgwhOr+tARNVmnpH+CphoJE0C26esiy04ibfKXtAcC35WnbId
         bBRN34s2a5dlVkkJQ/6Oiy/B5LvXB8jSqWJt7h4Ih3AO1llRclbY7TLs2byfDgzBQQsr
         Kh1ngZEvBqxlM8DmF3C+aExu90+u+00FH09cx3xZlJNlrLM2LlLQPM8gpWhYIiXPoaND
         ZPKC2anBgxIjBnYUgThdZUDHFiURdrketCRRROlG67B9w8VhsntTJKYMofqt6SmrEMjc
         n0ROzirrp5Ozw4XGBE29HPLyMmb9hJDvyh36QOn1RZPS463J/HSy93cp3M8HjoJiRRyR
         DbwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133596; x=1796738396;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XsNY3wCr8T4vlwYYw1QbEMAQNcNf7Ac/go2uvWi6MI8=;
        b=I8VGo36BM+CWmCfYxuAMXqpcJPiQTcDWvt+6rspAXXPpNE330TOjOcOAfrvS8GAfv7
         2W8vTsLPDxd9QxBs8NViU15nh1yXSijm0EHIKCU/M9aCkgM40PKMeRmT4420aWmB0qgy
         ijwbXYHWB8U8K2YxBBPb4Cush2wSXfhO9kKAsfSSOKXyDtnm93ASqxsCax5cUt5AyzUA
         nfzcSOewEosyC9sNmV9ALlUSruz0cSSW62oSy9+75eVROXdAq30ckVYuwmCmJXPq/9u3
         Nv6tAn10lBmdZtrNQEO/FgrynvJhgGp0YAxL1nkoHL4KB3oPqjconDMtmNP5BUYfAsL7
         GRRA==
X-Forwarded-Encrypted: i=1; AL+hErF89sOAvXBK4t2dRunPEW8bXsNyy+kSujiMXIzexmmDtr/XXmY/ZrwqPfjol/q6F7SXz1WEive3FIm4QmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+09/1iBpF1gy1A+2u8iWM2BO7+Y2dLsdHMlT9jtjgcvnoTxO1o
	RI5r1+V2eC6OJ7JO91svvaCGH+6xlfL8JKCfXezr4uN4knFbJzTBnw8Yuql4paWn6Y00i/hNJcH
	5CjWLtJCHY3krUHAZNKAI+Gd2k64uTzeaLxzwZN1hhZKB9iVQGqsg1VJBDxvenL668A==
X-Gm-Gg: AZFdTZcRaDUrvseAs+0MvULsGvuygM8Ezu7QiUSbGGzlLfvvkB47l9U17TPvJSa67Ot
	7wyZ0a5CCiEygSXiXk8H6/HcG7V23g2imLpMGhKB9VtMR6pOuSFAWXN0a9CzuJPmyiSXqe3E82O
	B/AcrWVjTO2Gc5yyqbnm9r8zfc8W55j7tSmnVuYQeGY6XiyOQiTGjszs10i+YYKS3kUoyPXw/bL
	1lomiQSyMZDhytHy+RBsjeDjSkgDrKnr8qJPTFDB0f3jYoVcQPlxQN6sQGyE2mdG8gNJ7N8FjkK
	Rv2Hg4xXnXVqVUCldzKjJiIpo9o3agJd+fWW79R4/oZKH0PLen8z9+9N/XnYjjjZHrAWrA3KEIK
	gbGJYUSd/6I6J8R8nzt2gdpSJkRzTPUg/SDPMeB9sN8VNAJLVGwKgF9lflt/kI0edaw3oAqqMhK
	LuZ9iAX3rfpH9BZHHMPpxMnKOM5PJFP2KpRbEOoTw=
X-Received: by 2002:a05:600c:64c8:b0:4bb:68e5:b952 with SMTP id 5b1f17b1804b1-4bb88819be1mr686745165e9.16.1796133596276;
        Tue, 01 Dec 2026 05:59:56 -0800 (PST)
X-Received: by 2002:a05:600c:64c8:b0:4bb:68e5:b952 with SMTP id 5b1f17b1804b1-4bb88819be1mr686744195e9.16.1796133595531;
        Tue, 01 Dec 2026 05:59:55 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm355998195e9.4.2026.12.01.05.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:59:55 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 3/5] drm/verisilicon: nuke planes' atomic_enable hooks
In-Reply-To: <20261118153448.375639-4-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-4-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 14:59:54 +0100
Message-ID: <xlv1wlptp0dh.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> The atomic_update hooks of both planes are just bailing out early when
> the planes are invisible, so it's reasonable to just remove these hooks
> and update the enabled state in atomic_update.
>
> This fixes the problem that invisible but enabled planes won't be
> shown when made visible, as pointed by Sashiko.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
