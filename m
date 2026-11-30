Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069647;
	b=lXRf/PHIjczNTa8WWbpnINhE8euJKxMUdGVCxHQtVJD+7QFFXgj3ptEv7bzsMClSN2in
	 aFWzerDLUCpVGluPA++Peb6UNLUmEQD3QiCPbYu/IwGOrCa8UWp57qj0cE7K2kA6A3hGo
	 S4sLqZHBBtpHo94yhZcRqs6P12e6WePFXNByrMPuRRTHypjgyC5u9c8ufR55iWKrJqFXd
	 h8YAhr4yc0FI+arao/qU2xZ4HuB5bhJPmoXsMTrChisnwQg6iXiomeS8roW66wbGIQF80
	 YFFc6th1ieEseAMmNNeESYN04yo8kpnEW0W1u5OId3cgOIRaHmDe/CUymU5PX+AtL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
	b=fDOZboX+76AdKR7chRvqJ3NnfOn5Bb9mvCip9isGMbQ2jRBIjzXoSu8+8ET6EEg9s52K
	 ENysE2cw0dOOKbXO2sZAAj6nE7ITShjAtsRHyj3WVHAplgQUhAYRyJmWiMiQtJ8FwrI5R
	 6T1hphtw93eszs9jjK2BPDPxxLoPGvSyTbh2/VNZQGV2Iffz/2aDHwKFO4Tvb0xKJCoIk
	 Gc5FkQ5CBLPIVs7o5nH/jPICj/NI+jKro7AKTd2JSz1ubLk4D6Xxme2o/TO3AD55roHeR
	 bxA9pnwKnRbtj6xf+d5y+mPVseMmiwBol3pgw73d6hDXbXZXK8hCuu8V34segYGIevg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTpS446a;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059FB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059FB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTpS446a
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ead9f60e26so9756862e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069646; x=1796674446; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
        b=XTpS446a2xE+dnUAU9g9e7H6RG9NrjLYeamGe3PJeNALuJWaGtEQ1V6IBcQVfsPESZ
         XQM1mzySyHZ9/PL78opBwSnvgBJb8rdOCabhnMu1QkDUn3PHy19arD+uihhzQOHODsEF
         A97oIczJggJ0cCyQtElaqHYUU968jxb1C/B673wiSwGn+/6J4o3OTgjUJ/ksYx7knqVA
         QzcHS3xTXFzy6LoF+AdTG7gtnLWm2bRLrWsKmyxKe2HKJnMwS+Vsh8WIbyRI1rBCOW5S
         gBYLzOx6g9O4qq5C1KdxqjcZMlrYPWsDPlM4bG+pkJCTxassiU4I7HyCJo943Von4QxC
         ohcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069646; x=1796674446;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
        b=a2PHEo3Yes4XG1aWjQTvp3tENEOS++jHOeo/h6V7GMSyooNYrDyL5hYT41YCco5rnv
         PAw1iz5/GLHIpgufILRJYDi/10vrHY6GnDQENg0xkWcpyr2BtwbIhZb3Q6Pr2k9F0wDJ
         hxTo3/NMIrJvD/iO1gKZAWvao+Zcgwk0a4QlWlaisKqSJDEOpuj0OhENxeKyzPU6lMxR
         pgiKoO2veJvKtACsvBn5JQHWdeJ885vPuGyabs94lBC/DOCjlpiGrz1JlHjUgpBlkSaR
         f4v1JSRcr0uWc6JMBSUJs/G+q/sc2l7ZHgQuXBySHbawXZzKG/AIDZJ6/biEErDM+QQ8
         mMag==
X-Forwarded-Encrypted: i=1; AL+hErHJtP+gkEpwaLDjSXxxaoa6y7KhV+xtJM2yMqcGIJGCR0pWO9NbshffdORmF6lapKIbcUC1qJ/5FS9ZnHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kc5QnrriZOhiGT0c0g6Urh4ao6kui4dkhp33PSadlKO96rUMu
	+B4UQhz5hPV6doOkmthB+6K3iiFoy8+UiE78WtItC1uU4joRkczA5Eh9
X-Gm-Gg: AZFdTZfhj8DzyQHeKCN7zI15QtetLeWhIMuRCeuqrbmg9KXE2rKvkEJGAm0wtWe5P0X
	hevLh4EBnIKMrfgizKyLjuIsx0K+1ucj0NbvHXUtMvY6yt77If4pAGYMI2xW+TI5/gOu1z1yfJt
	wIaTKM5/xOJCibaM0SX9SAbyMnNOq/MWHqtX8NgjXzpYh963dZGkBLCQqMdmjsNA/QpgylzWVaL
	BIhh3pulmUAmwgmIciJy0yAPJ8YtIitEK63c+Nw/hqu8yd2FSqD+OXHuo1c8szx0zFBxWaNtzlD
	3Rn6n91J0/KpC180BlfG0/UxiaRhEGjT6M5n+TK6ntJJ6FO6OYOgSMi04FOlv3BWQeKdK09ZUX4
	wnjheBuxqiA92GJvyXEhsm34i5UJ+sNLTU5sCB3BwqhJNnRK3pPN2/GVBPbsa9ShtUAlfWDw5rV
	fFk/o0hjAUGFdUGE8XmJgQbx9GURcOPi3c6xq7LFoQnRFxx7rZulLimK5C8srkJNNZVOpufwBwZ
	ptQSOZ9i33rBqkJZdGPjogiBL6psavnvx3N3caDd5c/hV+O74nYa5TrNPmDhzrGK//w+SnEz05P
	9VJOneDJcN/tp4TH3V1C9Xy+o1OYsW0Ek32G
X-Received: by 2002:a05:6122:180d:b0:5ee:5a50:be0d with SMTP id 71dfb90a1353d-5ee8adf698dmr15799926e0c.1.1796069645714;
        Mon, 30 Nov 2026 12:14:05 -0800 (PST)
Received: from localhost ([2804:30c:915:2300:82c4:399b:a3d4:4b54])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm2104948e0c.10.2026.11.30.12.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:05 -0800 (PST)
Date: Mon, 30 Nov 2026 17:15:36 -0300
From: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux@analog.com, Michael.Hennerich@analog.com, nuno.sa@analog.com,
	eblanc@baylibre.com, dlechner@baylibre.com, andy@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	olivier.moysan@foss.st.com
Subject: Re: [PATCH v2 0/5] Add support for ADA4355
Message-ID: <aw3ZaJTDA6Fl0BdO@debian-BULLSEYE-live-builder-AMD64>
References: <cover.1795816065.git.marcelo.schmitt@analog.com>
 <20261127233250.30bb880e@jic23-hlaptop>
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
In-Reply-To: <20261127233250.30bb880e@jic23-hlaptop>

On 11/27, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026 18:51:32 -0300
> Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:
> 
> > ADA4355 (and ADA4356) are programmable transimpedance, current to bits receivers.
> > ADA4356 main difference from ADA4355 is the set of configurable transimpedance
> > (Tz) options which result in different scaling to miliampere units.
> > 
> > Change log v1 -> v2:
> > [device tree]
> > - Added explanation about why the parts can have a fallback compatible.
> > [IIO]
> > - Improved backend interface documentation.
> > - Fixed mistake on the scale to mA.
> > - Made reads to the mA scale also synch with scale write operations.
> > - Set buffer setup ops to enable backend channel.
> > - Enabled vcc supply.
> > - Stop calibration on lane calibration error.
> > - Removed unneeded includes
> > - Alternative in_range check.
> > - Declaring loop counters within loop declaration.
> > - Unknown chip ID message update.
> > - No longer keeping extra IIO channel pointer in state struct.
> > 
> > Previous submissions:
> >   v1: https://lore.kernel.org/linux-iio/cover.1795003864.git.marcelo.schmitt@analog.com/
> I'm sure you'd check anyway but for anyone else reading along, Sashiko
> is not at all happy with the binding.
> 
The suggestions seem valid so I'll probably apply them all.

> + some smaller bits in the driver parts.
> 
They make sense. Thanks for reviewing.

> As such I might take a somewhat more superficial look than otherwise at least
> partly due to my 483 unread IIO related emails.
> 
No rush. This would probably not make it into kernel 7.4 and I'll be taking some
weeks off. v3 migth only be ready in late december.

Thanks,
Marcelo
