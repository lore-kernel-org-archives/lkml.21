Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180466;
	b=I6JELvCCQFN40GGW/jvroIMkoW1TdUT1Q6+ifVh0/zAuNAJvWNduN4ddxFlUY3HUmM7m
	 8P49eBqMqc1r8mPS//agQWvLJT0iWIiyXVBfnsZmCnupZSsJaJN1Bj6m9SKM1MTKf7K3d
	 sS1Si5UMx+nXE04yTNKh7mtx/r9nn7pXIuMrGlb9oPl+Rv0XduWwJ69ReNeOoPSxn2qj2
	 lZSHZ5LpxswhHWiSeuUcN1QOXRESU/kh58zexfJneyWfQGBV4FevJgeXstDqIHKwn7EQD
	 vVI5S6bb/IegdU5NGzSaOvVewwMwZ3X/Ep2dylTTe74o3EkFoSNoVyrjftU7sVOWCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
	b=1uCp2dXNPmoozthSV1gMGv/6zWMKZWYKx7AQQqclz+groB5lrqaHcQnKTQiY/IUuYdNT
	 VYcIuxl0iw/7lGQtqyNbAT9vTtLMhwZIH+seLl9gkEbAl/xrNGDgODHUfY4QRoYy/EO+S
	 03tgpgUGMYCu4suodVLChL9ILQT3OxRNyPYgrLSWC5Z4nSvgd2Wh11dAm0fCe9bTnhH7c
	 z4ZOmRsw2uL6ti9DlCqP/E2bVp8fB8kp6sNxac3pfvcY1svhrCRi9GlNBojE+h8D1A5O1
	 lqubGsHVvaH57KSX6xN3p6KiF56zVPNVmEF193ctFINZAaJ0TcAAOrDynsynLwauaOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lQ+68x+e;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C3E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lQ+68x+e
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso71197266b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796180464; x=1796785264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
        b=lQ+68x+eEEhfrljdCOB9nvMwIxvQRy0RWRnh6z0rg23eAVl5P0iE8E+Ihn68q8cJUt
         0ISQ/8s308DsqmEI9nFITTTPDbytFV7bU6l+S7LtOD1EPWTemRMd9Ls+DwAiLW48auqd
         2pBW5YUdYeuwTm3fhcTnpjcelYlwm0XrYr+Zc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180464; x=1796785264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
        b=n2Y53kyJiYFQAInNElqiQsjnjSPWgbRgb3IMQRADJOlY18MP5m6pf2HMJ0PmGrdK4O
         zUzXoODq1tHwfrG6vItFFpQu4iA9eXy42s36ftvTA8R0aAYWPGHX/jeWl0VbRRL9+EBf
         ZwtMST9u3mMYG8u8OD9gXRNFfT9ysvVkeB/DSRMjK8bQuQHFB+aFNXK0c+XGPIvof8B2
         xgMEydD1WuQ/rL5V9p7D1NbiDIa4AVD+aTUDxinrOH3h0Ixwu3wVL7aYsStNp4kzvsXJ
         hJrQoHIPUEuO7oveC8o13yZSBQcuY5oYlspUavCGUXIEVxlLak+P2ncjK0UVk8sadr23
         jsMQ==
X-Forwarded-Encrypted: i=1; AL+hErH8Q4MwE0Hex2gwdMeU86qHM5dvqZF01VElsaWs150/kOoXJFMV0Ehwpv6uwUzN3XxanGgRPN6mwOAUAmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8svrkOo1XzY55FRzBSOZ28JtuZ77XZfTOIHzPmvDaarOHKHu4s
	V4ZBiTfK2fOh/Jt1kC45BnlqOMjE0x3W34MsVg98wkrx1ASeVFzR/BKpFowuGv/BRZcxSYMDHRj
	wFgu+Wg==
X-Gm-Gg: AZFdTZdOj+/jwLqa76XGiJdxHHD1+i9YRcNVxzEuGWli9ezH81X9I8wggFuM5V0Bkot
	NBWMJQFgbbHeTrsRVc9mp2NO0hBveQCWvIxxJpsCzRhDLRH6whqmCJmXWaHlnZnB5Bp2Nkf1k0/
	RwPtBhfadrqk2XMl10mym4fl0pqEopv6zKoxlzgeBZXOXcGv9gdgec4Myx4Li5n6LjMTEm3uJq+
	1VrAlElHt+juQ4ah3u/U1eZSHpdQQFyUP1FtfMaFEUF08VXj7EepC2aydDGiMWwBw8ijr2pw510
	uQotg80ceEnZjenm/oNwa41w6U4/A7tUWieEwMmkQwdoMbFJCdXL90gVW7oafUmhoexx+fGmKb5
	U0EOaIlM4LkrgHbFfIao100y6LRsS601gGsnxpajBt8/FrCVAC9EMtO5IwWoGPg/ai9MIset4Dk
	renTB24dYaV8viaoAzEoLKFJi55SHZ1jw8Br63Z/FgiikA8f6IS5V4axXNMrcSniQzB0vqDIsFO
	BJ2ilQzzUam0Di6NTSnNBa0U3OgncSNFqu9cSeqNhBF/iKDbgiLA4LCz5CSlScSGzrqLp6qXPTl
	YonurKhd+m4Cs2NFyTegNzrpGOL5xNIsK2GcTdfnwYv+DoPeyqrmc5nFvIwL5D6MdAxui/bV1yS
	xkEbBNpVbsyHh
X-Received: by 2002:a17:907:5020:b0:c2a:b1cc:158d with SMTP id a640c23a62f3a-c513a89f470mr2047923166b.32.1796180464261;
        Tue, 01 Dec 2026 19:01:04 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea1fd8sm1296350466b.38.2026.12.01.19.01.03
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:01:03 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9570907f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:01:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTt1r7vzy0npwWLuV/472hYQMSiVAkU537sZdeqDuIz3KQ9wTggxTh6aWaFXV3CCsoQud0HcEOH3lEHvE=@vger.kernel.org
X-Received: by 2002:a05:6000:2605:b0:4c1:62a7:175d with SMTP id
 ffacd0b85a97d-4c162a7180cmr24876380f8f.40.1796180462680; Tue, 01 Dec 2026
 19:01:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201043357.2064027-1-hungen3108@gmail.com> <20261201043357.2064027-2-hungen3108@gmail.com>
In-Reply-To: <20261201043357.2064027-2-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:00:51 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Xyac+ZVznMehg3L0ZsHpMbHGquT-yC6aZM0F2vFPQ+Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qW68ASmvg2uutZu5VL4AG80sZWksh2-PxSjHwK5mr7p1lXXFsIVXpSOhQ
Message-ID: <CAD=FV=Xyac+ZVznMehg3L0ZsHpMbHGquT-yC6aZM0F2vFPQ+Ew@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
To: Hsieh Hung-En <hungen3108@gmail.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	airlied@gmail.com, simona@ffwll.ch, hoegeun.kwon@samsung.com, 
	human.hwang@samsung.com, dh09.lee@samsung.com, treding@nvidia.com, 
	andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Nov 30, 2026 at 8:34=E2=80=AFPM Hsieh Hung-En <hungen3108@gmail.com=
> wrote:
>
> If s6e3ha2_disable() returns an error from mipi_dsi_dcs_enter_sleep_mode(=
)
> or mipi_dsi_dcs_set_display_off(), drm_panel_disable() skips clearing
> panel->enabled and s6e3ha2_disable() also skips updating
> bl_dev->props.power. unprepare() still powers the panel off, but the next
> drm_panel_enable() sees the panel as already enabled and does nothing,
> leaving the panel dark.
>
> Log any DCS command failure, continue with the remaining disable sequence=
,
> and always return 0 from s6e3ha2_disable().
>
> Fixes: ed29f9426d9b ("drm/panel: Add support for S6E3HA2 panel driver on =
TM2 board")
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>  drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
