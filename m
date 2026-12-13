Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204268;
	b=4swyaTilH2UmLEBh21jqoN4Pc/6+ndF2bF4pkxKpH//WoSFtG741yOsiO8VMaLMY6RzR
	 3knN5eqSZx/fplXOkHi+w6DaAUCrDXeBVcBNr8g7WxHmeNhlj1oArIHPRwTLIwe6IUajP
	 +r6Xu5UWFXd2HYrHaASBodWGb+7nEd5wES2IO5wgFNtSqnzCMgXGSTBwSoNFpAmKLL8lb
	 WskMyVlRy515CHPzkZPlqJszBYrRyFoktkdczf/nse1NHiY2Btd9oovmT0oOB/8xorGN1
	 EvSHPpYf81h+Iv7Z+KaIJqHOPd4LF1cHMYPSdO8lVeVyBc9cqW0ETCYfJzIMQJiaIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
	b=HmfGIxinXQqh+JvAu05HngWh2anefvkT6WaJl3e+rqxse1LWsLqkrRXWhKgsjmn3W0Ym
	 ynjYbUfSDEQR0DiJBtLqmGQP7FOTz829e6xF+NtcLYR4DSxVC0tgJ8jCmvFc0fk5x8wGK
	 6KgBtQ1+1v7kVSkpFKNJ3w40+8q9ZP8xuobKwcUJPaclDWeXEU9Bprft4O8Ca+GU1fMDd
	 5ec6BxxeuYJ0VJSxbeOmTWS6bw5ebwdGuDW0FX/Q5oVaO0anLxTP9+qDnbp1GqjggPNG8
	 ZJFkgVI0/7qW2c9xebjViOYxEayEUiZFHy6Em0MtMBQyB4PiklhcL8bTln1hbzZIslA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gibCaRab;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1C3606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1C3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gibCaRab
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so930231a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797204267; x=1797809067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
        b=gibCaRabDnIsK7XXsmKl2UNvL/q3flqkSPn6c6w4yeH1P8dhh7rsDbBMCg01CTnK7O
         PsD8ErDpPX7jDpaafFc5PN+o484b1m71YeSn1NEy/nVRkLhEB6O3mIsSRi+Yskk56j3G
         MiFtToQDU3TqlFQCrCoHir8NosONMeksi3R09j/cIjai6dZivBkSlAScnytqbg/rgT7b
         FUUlTNSA0So8fsu5OZpAVf9zHaxtsuVbr0rcrPrqR2iO5vxO+9u6S5v4EK3S28WuCcvW
         4mU/EVVdy3fnwZv5sSUhRsmXPPIELYRruhJr30cvZ569kkxt5ww4S8kiqnv8YEQZhUH6
         kVxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204267; x=1797809067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
        b=1Q0YkL1omdASxL4WfUv4lblMVkLdQv1FuG0T8V/SqKAZL6MjbTK69j5w+NKTqnB+cL
         OJOd/mjgbQhfzuWMYOFgprNjt9RJmQThbSZ03RHQmV+SbrgPmJl9ygLwaHXypyKkojCp
         gP1TvzgWjTzOJo/oaEy5s9dsrvCuvYRnYZ48zRpw5t2O3Y2RsWfDzlXtoQ2NCyDlz3wM
         dwcK+tm/HgSSEALtDcQvcpBPr+zT5V7hl7cmi5sbx70aAkokpz7jJAIgUZ4POhEeTj3w
         Gfap+2q7S98nQo51iM91aOaqCqiWGaJtNDl2hfv+PYHCrkTp21ojygSiCr//EjbXk8Lt
         0knQ==
X-Forwarded-Encrypted: i=1; AL+hErEyOkKRL8d5GaAO4x1iwh0puMAe81QuBH1gdzVM+KSkc5LEEgQ/FsY99gTGZEjWOq/Sjs1+P1MrRjR2nIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z91BpcplwkCvpC9/xWKOKeXN0V/9sdH58zf5sTbuReP52m8+r03
	9uPoXF/jEqfmyo6XKe0ZxeJkBWUaubfe2HvbeDKV47HTj2EvSuVAR1lh5ZgjiIu5hOJepOYkQ8H
	zjZNh1DM=
X-Gm-Gg: AZFdTZe2TBwhefrhDBY1GWqSXYEhN5wbEzhZChZ5pMzNAr1FcGdOfUUTUK2DxKlnVTO
	BJSFVdjJeIHohlNTESblwcYx/9lhIUdv8FJns+O/GyQt/5OM7GRmGDFEyGrUOZFXF6hNlL5G7nx
	XCyACaldH4KVyYCt75X9sV65d8XgO/cwhBHbRSOUi7XT66PvVG8jGQH0zUfu9JhRDnh0wDnQRio
	tcriBCq10KwlbxwhnVzua8RoaU67ovYvaaKTWWp6nIJlwZwJTwqmKfCgo7hLe1IQdE/NAM+OZ62
	v2ICizZZm2rWncYmVrrHrVBB/mGrdHr7hw9zpyVnU8niV9sOAUmfVDJh3/KXuOCzuUguma3elmh
	YcErvPt8WdoHMULhs1HZYNAnCdMgQlfsnQKwLqfN1v/C/Jo+aiWkxaLzxa1LE95TvwlpQjgWUjE
	302NVgzsNjBrenp6icjSaEJ+HhoMt4sX0Vc5uE+1u846z8HuzCze9MpNA2FJoqEABHFXzGxS95p
	RIHhE4MIMa56x88G37sRTJBVLsnX+A5dDv1Q6Dl0cndturg4jA+irfVGHkhWzsrbNz6LS4BtvuH
	9TfMfHAJQUGc22i2IJEx1Nlw/2LGLqMDH5zKNJVq1Rcp/AWxIoaEXH3O8WmoUm2dsFE/Mdv8nt6
	9qx8EXjxMwj1w6w==
X-Received: by 2002:a05:6a21:ed0d:b0:3de:7add:653f with SMTP id adf61e73a8af0-422f4677ecfmr3299225637.44.1797204266981;
        Sun, 13 Dec 2026 15:24:26 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe37e2sm1620674a12.17.2026.12.13.15.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:24:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:24:23 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Arien Judge <arien.judge@morsemicro.com>, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] wifi: mm81x: init rate control before
 ieee80211_register_hw()
Message-ID: <r4cr54ekpt7pgua57dtiiipk7n2tfhfea2n2c42h3hevchm4fc@wayk75z6caaw>
References: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>

> Cc: stable@vger.kernel.org

This is not critical, please don't Cc stable.

lachlan
