Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358896;
	b=cUtJViAx/q0TVST5Cc2emUj7CtCryfnuRUto5ctB0pBie3zvR3K7muPV+FGCUswy2vgV
	 ZzJn+8OobfQDbJ33TFA5B8mOcb/rY+PJqK5hPwq81VKXerOqEOYUtZbGtkgVPOu+FF3vU
	 lfnvzfsaujCDgzynZUL4opqVlQ7o6O2L8TrxSmyY6a0HOJfUKJERiS3lcjNh4XIFazr58
	 jM8sAu/MRMmg+kaLkIouBDarq+mpTxOZh3cCoeWeJfP7EifZKwVpvgWr2J74mD9aBj3q4
	 zqm60OUig26Z53KilHT+j2XisK+nfm3pidhrTlyOhlzI73fl7uAyoOfPsjO3nk6B4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
	b=K/z5I4z2rd3dtw2Q1TL3nD4GAEZgsWfhWulG/UtJ6ZYAo4v8yU4TekAF6P6m/zIHW+QQ
	 NK1Ot4KqxRnR3WoBr64aFl0y3RR1TgcCmKncqfyZkisBt/4w8lHlG5xVtI+OxZYJuopfV
	 ss+Gde+/XxCFCWz9uo/i+B+0XDNu3kYzghWlasWuoVy5d+lrq6ZEUxtLC/GlCeeM6VQye
	 op245jorRlZaHPVW6OvxIkJ42qtj92UWu/0AHfjrUfaGE4aU0p+ndkPKo7QCXvmbH/aYj
	 G6ZYAxeXQgTi528c+/4uoWZ+2ldq1DIm05E+kYc4CKyCphZvq+q8W3D8VLwH+Mazg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="umhx/imU";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D382606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D382606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhx/imU
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso1627074a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798358896; x=1798963696; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
        b=umhx/imUX730HW2kTDYf0ia8jmaFzTtDtE21hCx3SJT6cmKTm0RArzC122h1VFybfd
         g86plcr5s0jSXlxDMZqdxM1Mic19hpa7nwiXpk+YQ6fkH93SqoAQi75J/3dL4el9Qe6b
         DLH3mzX87AQFHvLwVqH0mp1EmO0G2PgswcybDLj9zqWjbgJCO5NYJyN6ENkqqFmEpuPz
         amebnEh09hkO4WSCDmU09nKC/OgLIviCbXdFZ4rHd7sH64OCu12Up5cTkG3S9M7nMere
         G4NRF84MsUmdnta9SdxRZkL3nqinkQhA9o+gej1twvvpvql3pUjHeXLA19RfZJR9Fliy
         kUkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798358896; x=1798963696;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
        b=2m/agbVnKaZpMNZahjUa+1RUo6kMH3/XuPZgHjN5ViQ82qdIYwxwsL5M3FR09GySYk
         8TPDq4ZUgBT0TalMZHjKki/eyIGlNoQ/3anC44vl5QarLmh6NUI/tD0D7YqWNTQ3r9jr
         DpdVPFsMi7ctNM6NfdCfAV9GTnF+IxvfzhE27I3SVZdXHi+Bzyg0QHWD8uviYZAn3LtR
         T9GwEquKv/teu6sT+lPQEFga9gNfmHusjucPu/VKLh9vrGmlF7ceAG188BAxjCcfPrsE
         PFhQCKzE/iI5wqX5s1VGNZA82jFC9dgjNMgDSZHPugbxN7xe/92L4593r/niuVjEdpvn
         hLUA==
X-Forwarded-Encrypted: i=1; AL+hErEzt+GmeYhIgoLGF7KrjryWtfxLDNCUzPiTOXLZR/VL1eyF32jxZBUeqAXBs6fopc9PhK+bqgcj3pY7Y4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1yUWgcJB5HyfC7CpR86KvO0wa0btofUH63bdEkC6i80imjLth
	YRe+41Jym6BgHtyULhn6AhMQgN3dRHT26BEa2mf1cQMy7drIQQMj8muq
X-Gm-Gg: AZFdTZeups/yu1dQqKh4RhnI2yiwhmFU9eEssxqkU8N4kAbBXzXTkdts1uNis4vQxiq
	Ljf76F/xTY/GzuSsfZuXVmfA9nvJNT3YxfJamsETA/9wLWIP/9I/nec9U/3jFJVS0Crd6VTcOAX
	DujuH+FZac70LJCu3R/0ZqLRSaW+LjIsoPthyuJz/UFntD9zjRb4DtwmTA3+iudVAD/e/7VNLtq
	wQnGwol8kVJ5HcSF0+NHt9T5rLoQVno7xPJsVHSx43xzIXTF1ooKb0XsMsD8/nfZviZsTJamDsR
	OjW2N0S1XKVkkm7psMtcALnc1ZNnUriFP6zZSEzk36OA79qIl4ItHITVq7NKFxTapil9/P4JiKJ
	siNPLl6dID5lijh5EKq0I6ZK4Gf4rgjcL6OiRYxWD4p5Diak+xu+ioQyle9jDdk8DAFT65YapCP
	zOa7hvUg8UyTqE38Ddu5Rih7FTnVYxPvd8j69Afiut97uqohoKeAcSVWQFR6I3JbdI7j+y5KsTR
	H/as9v+hdlxOPEjisqZCJVu+QpIPaaKmeITiTNypsTTzdkmd/gIVcFgiiPE3S+aminFTVnBSeKA
	BqmNu2PPfrvJl5h4y2DzrA3GQVFWElBs+0u7shWybovfzGSl5kAJJDA8uabQEQ==
X-Received: by 2002:a17:90b:5806:b0:3bb:9c2a:a259 with SMTP id 98e67ed59e1d1-3bbbb4a13cemr12638650a91.19.1798358895798;
        Sun, 27 Dec 2026 00:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm33082280a91.3.2026.12.27.00.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:08:15 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksandr.loktionov@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY type dump
Date: Sun, 27 Dec 2026 08:01:16 +0000
Message-ID: <179835847619.1229266.15363582470161065951@gmail.com>
In-Reply-To: <179818189086.179043.16583790172317675141@kernel.org>
References: <179818189086.179043.16583790172317675141@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Is this enough to make advertised modes that include 200G settable?

No, not on its own. ice_speed_to_aq_link() also needs a SPEED_200000
case. I sent that as a separate patch on the same day:

  [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed mapping
  https://lore.kernel.org/r/179800900787.3076131.17741693885420815262@gmail.c=
om

It adds exactly the case suggested here. The two patches are best
applied together, so I do not plan a v4 of this one.

The ICE_CFG_BUSY and link info issues were there before this patch and
would need separate fixes.

Thanks,
Alex
