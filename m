Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635701;
	b=f5qlk/h3fmlmzLpnAX2Rzw+aTrvB8e5iKofUd0Oqwet4LkOfw9S+RTQz/Tc3uGDIfAba
	 InAhXpp+hEeROtnB66jr/MTiy0f/T2fUzpfKJxCsvT2bDVR+OPXlhNjlGtA6R14iSYIDy
	 WcrY3S65i4ETgELxDKi3N13BfMLZcPfi9erA3jbhxsy0jCK0VHWmutMJlSKvPEyeGwTrT
	 uZCFr/lItlVhmrpjcDmwlXu9btubyL5h1TNe5JwSu/sJSdJyx6u8R5sAvSDV0gZA7Obys
	 6xgO8RpzK7oFzprNzy243OlsukYMhK/3oG0rax0grIuCtI7A6os7mWLtKq/26v0Jc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
	b=fjwM5ch99JeWjLkNqPzKL1XElanxToANCJGKJlSds6WsRngfWcwigIlfrhZ5lHhIQb7e
	 ykqOtwAYRox0qxksX9dahAE6l78BKDhThg7WapalbI8csvRjscCP4rhVZFGfvdB0lS7Y2
	 vm/mf+lwM6ZbY9N1YgdxysAd9lthAZOU3F3vNd0K9nMhri9Q+5b1JpUV60ih0qWwB7fma
	 3zqSmpLbTR6mU6gHYGmwLm0Kgve3Vn79gPKvW3VzqvDWqMi2rmcgqCO1O3X8MN7pW6yFH
	 pbxTu8CJCGXzO+TFz9LckPQzKJpzFgC5oHL/UZhTff9suIVTfshoo1loKbxQaZ1THAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qyKYo/N0";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BA7606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BA7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyKYo/N0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso59080355e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635700; x=1799240500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=qyKYo/N0VkhBViXaI5RWInqPM5o+32gf0St/yEK6brD3j8+3KHNooxNmjrTkjX3v69
         hYornxIZOo/RmWyC0QE7N3cE27Pll0nbu0lfN7nZeVy+J8mCe+84T/e1N5zcFlf8RCWq
         o2MCz1RkXsgGop4J9d8GyFs7lLynFrDx2jjPAj9nwBIm9Nvi+gMiX7X1Au0bSTqRKJgh
         4c6dHr2cTQE0BF5uOl/D2NzB8A81ZWArBT9izc18oU8ILo/N/B4aVO4tXv7Hcf8BHFzV
         bysCxEz+8tFNIGIVYhWungWLvCjF3s92WxMBh7YokMpncFF5UpytQmUH8EOmx+kXXgx0
         9+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635700; x=1799240500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=aruNgYdw4xIHAQl5YqMWcIq8V4fkna/mjgcX0I5X2PMTf3Uo2yooWtXMwq9rXRVMMr
         eTkfySkhPxYN1rkzfC7146BO6tW/4VA/2uqgKd9JJ83jDUUIlgUk1YBU6z+1JHDR2BKl
         KhMjNyZqalUOMWEXaapdVv8f9FDEDXUs39Jt5OGkac7K/Avs1p4gHdRZIe0cCZPuoi1C
         H3r1BYaAheB1GpRZkAMWDHzROCwqMpnB9tU8rKeshfTo5fyOTbmCg6UOigF3lSAhj/zV
         qwU4jqkWYb57cCqAU3alx+eFADDzocNsAXZco4xNZ6/9PBWJ/l5h3vxECRbqVx9BEV+g
         CZMA==
X-Forwarded-Encrypted: i=1; AL+hErFK+LhVJ/kloPz15NluM8vnNfdDn0J4zF9R9s7Eh67isoeLfrrKFqU/uOmd3qiSaAOLJAzc3z69dRd2tsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiAHf/9X99hFG1GDrTiel2EILF7mBj5pe90OLDHJv368wWjZCK
	pnWsKF5o4OI1a8lfm/MefkeqNhCRnhx8UZZTbq4Mitp8btDx6gOWBJoH
X-Gm-Gg: AZFdTZf94WFfD/g1dyggH6x+je892dvZzV1ygpU2ATugvF660CXgAJ6iAoz+fAk3o6r
	/PUh2/t0TKalAaoosSmspJ1FF05k+326Ec30DIdy7whwOyAOafan/GjbhNri7yVSF2BieZhNQ6E
	XfQ9ByzbFt0sIgd1d8XLn4CvsU2oJo5W7q/WdwHbMwPkTV2GTwf6tz26qfnKIV3jQUzgnDM5zE6
	so6ekIJIItmd4gW07lhZ/XOC3vwqbWaxqB4xz/SbFDTWz5wLCgsLkUjOBKaWXt/WmEv4c3YsTk7
	BO/ioPWuU4l3kG4dlZp7SV3K8ngFXv0dPYILC4WuF86lRZWAq4rIKQaxoC/GzFDRVd5GiYl5YPD
	AILRDmyKOSUYMrS/9FnphsfK6pdvSI5jus/BZh8eB4hhXgeQ5HUtujohuV0LvgZOVvZvAILl0iS
	5iKs3C2BSzg14KW2wFukcqr5F+5//VzdJyEqD+yw8O95xcOjuV3/XTPDFQbBEp2KmtxLiCBD6Qz
	2I1KFGYCNDhFxd7JDqg8cUeaqSsN4SvJyO+JZA56J/lHxcXObnt5J/VgoYbZTJbZYN/fvpcm1xI
	ZZoRFYoxn33RFq5RQ9IgSDenrNoGDG8gFsvAkT0dq74NQP2eOQnrK5YZ/T9YV+6G1o8=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr436642015e9.7.1798635699419;
        Wed, 30 Dec 2026 05:01:39 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm639844455e9.10.2026.12.30.05.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:01:38 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Igor Velkov <iav@iav.lv>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware suspend
Date: Wed, 30 Dec 2026 14:01:33 +0100
Message-ID: <20261230130133.424646-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Igor,

I tested this on a Khadas VIM3 (Amlogic A311D, G12B) with
7.4.0-next-20261221+ (your patch applied on top of next-20261221).

On this board, deep suspend (mem) with the default ondemand governor
used to hang on resume; only the performance governor was a usable
workaround. With your patch, the board resumes reliably and the first
OPP switch after resume no longer hangs.

Tested over a dozen mem-to-RAM resume cycles, including:
 - ondemand idle and several cycles with both clusters forced to 1 GHz;
 - performance -> mem -> ondemand after resume;
 - switching to the top OPPs (1.8 GHz little / 2.208 GHz big) after
   resume.

The firmware leaves the PLLs disabled and in reset as you described
(e.g. HHI_SYS_PLL_CNTL0 goes from 0xd80204fa to 0x280204fa or from
0xd8010486 to 0x28010486; HHI_SYS1_PLL_CNTL0 from 0xd80204e9 to
0x280204e9), and your hooks restored them in these runs.

One observation, in case it is useful for a v2: when the big cluster is
parked on cpub_clk_dyn at 1 GHz while sys_pll was left programmed at
1.608 GHz (saved CPU control 0x64010400, saved sys_pll control
0xd8010486), the resume hook occasionally timed out waiting for lock:

  sys_pll_dco: restore failed pll=0x18010486
  sys_pll_dco: no lock after resume, CPU left on cpub_clk_dyn

The board still resumed and a subsequent switch to performance and the
top OPPs (1.8 / 2.208 GHz) worked, so in our runs this looked like a
benign lock timeout at the lower OPP voltage rather than a hang, but it
is probably worth being aware of.

I only have G12B (VIM3) hardware, so G12A and SM1 remain untested on my
side.

Tested-by: Jose Nieto <jnieto.alaber@gmail.com>

I understand from Jerome's reply that the notifier-based approach is not
the preferred long-term solution; I am reporting this as VIM3 regression
data and am happy to test a rework on VIM3 if useful.

Thanks,
Jose
