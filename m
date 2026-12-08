Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751205;
	b=gBS9iBC629zpIi2ANZd7UT8+QR6s4QsKh7e5thnDSVZOqSJ2h69nXGxhd+d5JY1dWL+2
	 cEKxD/3fTKvGofUxUrIl+gMzTpkDYYiL80vlZqawhrNzvaoWnO56AtIOoSBK88GqQoekP
	 jN6Xm30EQmgvY7CrVSA70wPDKO1NwtW8Iy8MCCgYxhh+kikDJmlzXuHfJoT5lmdEl3/JR
	 HTYC6qx/M9ndHsBDKDg82m8aozZHuo1HdPfwiEeyBRJ4f3yoJyT4mWsbWMN6rDBsy0JFY
	 eltqAqyhnZ/rLhrEOHGgILibc1CIP/d1XBmhBXLEcVvfMUfiMT+BBgQpcZulndPIKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
	b=HtiqmWoRv6mJgMM/bWJQizOdUHL9xtVm6RwXUn2+hxNQrrGNbGoYcz8ghws8bctkER95
	 PQyJg6Sjwrvvtm+t/d5jGPfFqzu5TAQ4WkcU5FsoUgUb2fsFdmB4HOcFUHyr6A2NAerJM
	 pcBrHaXT9gCrhKrrB97rhC3vEBFSWMC0q0J8JPLBeEIVPDaT+sG/+ioh1Gs5ukdJQ23FD
	 gpkN83lMkucKTIroO/RXpfIiNxVBgylI63t7YUlOD7DCYx5LUG71g5+6Iz3ChqjLinL4S
	 RdIBWLf0tS0ALeARyBphj1KyhQVranbbIsV4/JBZpLMU2qA3nJEAEaXFYItC33a5HwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hx07ry8g;
	arc=none smtp.remote-ip=74.125.228.139
Received: from mail-ej2-f11.google.com (mail-ej2-f11.google.com [74.125.228.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7260606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7260606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hx07ry8g
Received: by mail-ej2-f11.google.com with SMTP id a640c23a62f3a-c556503e58fso81677066b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751203; x=1797356003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
        b=Hx07ry8gJbdD20fXuVhe7SSZewvm0TpW+WSMSHVmY+5K4Vk92vpiUMOUfJlZbimG1x
         DqBlBKl7JQJjHZK9e83js/XUQr7tW9DyrxAONqUJ9Gij/PHaZhVkzysoBDQ+vqQt8UGs
         DT8Se3XYAeIelywgLu+4HTbSPa+N6i7APcEQkOMzUxyHYBdLX+xLH0HpED9Wc4tnO7gf
         RYdZo9/cWfkyjfMB6XL/d237Uh77DQnagKBYYM5csOe//NSO7xzFf22ven53ByJm1TIQ
         t4usqs5h9T7eEwDbAsbak3uYx3PdpflQTVH8m2pwhoOKzJt5DiQt/w5+5zUpbRhs6Vwm
         ikWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751203; x=1797356003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
        b=RJjoZBZUzu2GJraiVsdeQ9H2TFMD2/dslqkeRJDOvjJhASvA9d35blL9m0bkfT3WEq
         ZgetQnXkfWfaHMP6uRFWsmmOOiKk4isM24A244RElv6Epz5wDMrIYlZJnUtcmxnzoIJr
         5Xp8JcKLCduw6i3w+MleJX23GXKmb9S8UFu2J2Pq7pVGZ/1C0OomMrQ7M4aeLWKvMnE/
         +qxvaSFNBbmEG2xB9/WD8/U5ufOeCCJDo1KPLa0Ax4gFiJ+LDZIxaJMIDrGL64dfeIQD
         o5WQJoSvLrRIsVSxqdQggwHmRL2+7JdpU+0+IgO1kAdfF1jPyZG8nS4CzmMZv4U0ap71
         H8Aw==
X-Forwarded-Encrypted: i=1; AL+hErE9GCMSjlmYLkJDUSuhisf/tmWvcchdGWvv9sGYwwSmILPQGjVEPKCiLH+89WDv3NH+ma/NXab9BhqyZb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dAydJ/Y4PhYDKsPEvdWw7hix0yzJ2gWeOmA9re2m5GTbNLYKN
	5N09oCEBmorpKYGJ5ngyeP8O/Dchwxkhy0p/e7G+5KM+t/1wjwePCYbU
X-Gm-Gg: AZFdTZc7ennb7qGh/rBRfHZ6NGFQcCe4lCsf/MHj9u5cesy9wgiUlEwPZ74lXo+kHhH
	W/OvKnCEXFn7h+EazSi2Z1tZeeQzkhh7uKJQyDkr6YsSue2vBP2ABuiXbi5C8V+jlM1CZNDK4kv
	EJ+HqLGyajFQMOnfFygdVTVQ2Q644O0zIv4sdj4k9PCjAnT7UrGRyaapQ7h/kjSZ+MMm/A8JyUy
	f11hX1q/nyUuUhPNmVYoiXnAe8gq1kxc8u2uVuZdXbEpdAJ6PjqwcqVUnITf/A6O89qkQtb6xYN
	/DNg/M2oXv0hy89eSAPn+OOiU7a0mJsKI6O+aBLa8IQFRgCAUNhuvpQKlwqiHv4KNjFTvb7iO5F
	ObemX3R9yAfDFVKZM+EkHAeYqnwG08uIlQjLS8WgA362MLc6OGoy5y0KqdEgk84CfoSRgRjIzaJ
	IfORJq0K/AvPUnIwU+GRYz6zMtj0dfoTgQPcuxbT3yH4BeqV+gmRaqI4jPnm/JfIhffIIJAcRgU
	rLUdN3ByEKdilGnx61pOgvz5Baio8ZUxtr8JRK/GaKA5cm3y7ZjjMlBJYu5oXUJTJJ6zOwWP+U7
	kS7l9UcCmSzXG2X5+RVSHXce3xzk2qkzb0PXxj6bPGPaleajDQG3DUz0rPId5jVS0exzLJSC3N+
	EgAUhllk10DcdwYU/tumrIXIltw==
X-Received: by 2002:a17:906:ef0b:b0:c51:e6ed:9e0c with SMTP id a640c23a62f3a-c5595f7b1b8mr24267866b.12.1796751203185;
        Tue, 08 Dec 2026 09:33:23 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55924f4586sm19293866b.19.2026.12.08.09.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:22 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: beat@softbase.tech
Cc: abhinav.kumar@linux.dev,
	airlied@gmail.com,
	dri-devel@lists.freedesktop.org,
	federico@izzo.pro,
	freedreno@lists.freedesktop.org,
	jesszhan0024@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	marijn.suijten@somainline.org,
	robin.clark@oss.qualcomm.com,
	sean@poorly.run,
	simona@ffwll.ch
Subject: Re: [PATCH v2 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Tue,  8 Dec 2026 18:33:08 +0100
Message-ID: <20261208173308.4150270-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261101122943.8155-1-beat@softbase.tech>
References: <20261101122943.8155-1-beat@softbase.tech>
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

On Sun, Nov 01, 2026 at 01:26:56PM +0100, Beat M. Liechti wrote:
> Closing the lid of an X1E laptop under GNOME with an external display
> attached moves the still active external CRTC to other CTL/LM blocks
> without a modeset, which ends in SMMU faults and a hung display
> pipeline.

Hi Beat,

I ran into the same bug on SM8550 (Xiaomi 13 Ultra, out-of-tree board
support: DSI command-mode panel with DSC, plus DP over USB-C) with
KWin 6.

On the first login after boot, the session's first commit disables
the DSI CRTC and sets GAMMA_LUT/CTM on the DP CRTC. DPU tracepoints
showed DP being reserved again on the freed LM0/LM1 and CTL0 (it was
on LM2/CTL1), with no encoder disable or enable. The hardware kept
scanning out through CTL1 from the login screen's framebuffer, which
had already been freed. The display SMMU then faulted at the refresh
rate and the monitor stayed black or showed garbage until the next
DP modeset.

With both patches applied on top of v7.4-rc6:

- first login after boot: 3 out of 3 good, no SMMU faults (6 out of
  6 bad without the series);
- switching the colour profile on both outputs, Night Light on and
  off, DP output off and on, and DPMS off and on 10 times: no faults
  and no rejected atomic commits.

I'm happy to run the same tests again on v3.

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DP

Thanks,
Zhongyuan
