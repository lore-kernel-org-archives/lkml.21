Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248432;
	b=sloVO2JRA8/eyDgb3bi9u8cqXo92cn0hUvYdz1UpCbh7y42zGD8JavtZ/pqFPoPHHWtD
	 QYWDZ3a1DI8vUKUKhNkKf438yRLq1cA48UMq5GidPLRuhm6/V6rWihI8p52yiAgkU/14y
	 Pt+GTFSXogVEvG/XFNZvjnHy8iRJ41dfj4wQyj831Xv4pc//ZONIbm+0E2cEMCA4OF/HG
	 /eS/J91B8TigYE9Gxea8skm4e3XBBWyBREy0lIEu6YRy2l/bgD4t/OYs80vO0zWXFoLLJ
	 PbQeMmsH+BaExHYjAgTPdk6/QKmVy6bCyayR0ItYvkv/Mxvd5CkYR9URKth5n6Kgzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
	b=T+P+cvQ3kRjyI2wn1UfRVB0mzDFbUctR2qKBMWG/9uPMdWXwAqbkp1g3Ls5EAqT5Vrjc
	 nYkt6kUJc9iwXcOTFJmbRW8ZGnyA+sGAVbN0M8WHxVqaI/oE4uM297/NZO5XBj9TqiaUB
	 YhA7B+2febQFQhJlhHl+3kvPM0SDRK8jf5Iy2oPt7YKLUVbsUHu848DMnvVkR9weCic60
	 BHJF0V9hY9FpmiGyyuA0iYYWFPcWZ9caGuCfLDZ446xPkek1Y2E/GUDXEf7YJnQe7jx9C
	 L5ELNpzAIsPdrsIReop0zVJSMSdOyc/xejsCCpUaN/U7Xf2vA3xxQ0Y2n4EGDYKczDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E66B606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E66B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92106d5371dso51402176d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798248426; x=1798853226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=ILsbzXtjasNOZ2SIO1irWUvNGjhisA81jgISjXuCMm87T/eHk85gx25M2gOTNQ/9r0
         OoxS4h0khIDgCT9Bt8JOjpb9rQmrwj/cocuBBRz0ou5155mebXgBMOx7hPqbaJn0fzcT
         joXqRpgM8fPbD8NRsZmXcJ80JQM8DLih8EEGkpFKrHOTrMwX40hVKC726WOGVA5NPPkS
         voeS6hjwBgZ3LVRbSUR38LEmNwaslVDlnZqknl/0iBG5lAJWi0RNmBBuA+vAbtclgI7d
         zE40VfcNqiv61Znv7yseFGrldosN8U69bG9/fsvfEqxk3I85f1lK5o7u/tTbaQH8mLmY
         fN9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248426; x=1798853226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=CE1AbCHtgDfRM88+4GUV4rNYvAdGOvsiQXR6UvkvT9ERHCykjDjx3DdgA/YPGHmDxv
         xEO9DO7zX44AMCl1b/FOGh/08MFSwonze+S8mm8ocus0VzDaTsrkAAG2wZHsE9jZ7vLi
         NT48VOe0MjFkz1/i6rUOxmTWv8KuU5cDRpknNBGQs1LlLZ6L/nJ9FgG47PxEi+sN+WaI
         t+cfmGc+f9tqir7bPropUqE30fCSOpG/yGVid/RRl0qfb1jj7F6gWQd06aN5pThmW2n3
         OCkMO7Uzoc08OtyfIXkuvavLCeBcOVS2y2U2bcczxYSeeZGIrSzPhKlz8x5zn2oVZca8
         c2Tg==
X-Forwarded-Encrypted: i=1; AL+hErEhWL4E809jIRS7AMiIlyN335PKTigiSMythRCA9F7Txi7E0z+6njWPKRxAY3dXhg3E3QqET3dTwB/dHBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHZR6zE12tkUxCzBSRNOaXPnBTpOV7sHYyfjQnaaOtyJ7+4OWc
	1SLXzIOlcHdDbesWnEXxs33Itml4BmCrN7Yj5FI5ExEGnZuVmlgEJulopTwxlMT4fKU=
X-Gm-Gg: AZFdTZep5bfh4pArymg0RQqo0iY1HCUOJRDnI6fshYKD/uPjMxxX7J8VUMxPMxQQVKf
	DHwU03ymK3IpbB+rTBNCb/sqgjngx3w9tWujSb/fYiVzxGxuo0FbjJTTlUE4YOtHlmRs1clw5WD
	JxfDSjOkw8Bgb45jCWiGSaJ2R/vTZxeKPxGvU9Vdcl6IixFlnou2X5iGjJ4CMakiEeTZsYPe91K
	8TFfXjNV+O92XOY85pRNGHKGyyyWnJ0NQXHGpfgZDANULzQTdXe+CeOS7+2WaHITuxZwhoRDAfM
	JPXxkh7mib23FXtkYklHePf3G3eRbkmyC5UfSTIYkeLO33EUNrgrfTT6yhp2sLu3cpGS7b2qDr9
	ifrPp3+pcQOh4Ne2Pob1aacvUT/H5iVDp/o0IJkdMh481I9N04JbjbBI90geVbyUL6HstvYso/2
	gkR2ROyC+DE5prFJYDvj7UhE6ytbZsr9PrYaHsr7WN4W4guI01JBSmAbCdzyiBvgMaQsD9hUd1H
	Zfw+8JJ8PT4mhFSRfXdPLsoCUqGU3YWo8eBCaliz4d3KO4XMiQBR5LN3TY28BX00g8yPpjnBfjb
	o0cZ2MglRSIdKlfgxTbSx96QahU=
X-Received: by 2002:ad4:5de1:0:b0:924:729e:afba with SMTP id 6a1803df08f44-9249fdc7b36mr221170586d6.10.1798248426152;
        Fri, 25 Dec 2026 17:27:06 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm139087596d6.37.2026.12.25.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:27:05 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Tobias Heider <tobias.heider@canonical.com>,
	Val Packett <val@packett.cool>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 0/3] Introduce EC driver for Snapdragon X1E based Dell XPS 13 9345
Date: Fri, 25 Dec 2026 20:27:02 -0500
Message-ID: <20261226012702.13779-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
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

On Mon, 07 Dec 2026 12:07:09 +0900, Aleksandrs Vinarskis wrote:
> This series adds Embedded Controller (EC) driver for Dell XPS 13 9345.

Thanks for doing the teardown and settling the thermistor map.

I tested v9 on my XPS 13 9345 (BIOS 2.15.0) on v7.4-rc5 with the merged
board thermal zones (1738fe52e5fd) carried alongside; 1/3 and 2/3
applied verbatim and 3/3 applied after re-contexting the pinctrl hunk
against a local camera carry.

1. Probe, IIO labels, and thermal zones: clean.

   dell_xps_ec probes and binds to i2c5 (0x3b) with no dmesg warnings
   or missing-thermistor messages, and b94000.i2c polls steadily
   (~90-100 IRQ/s). All seven in_temp*_label entries match your
   teardown table and read within 0.025 C of sys-therm1..7:

     in_temp330  lpddr5_therm             40.241 C  (sys-therm1: 40.266)
     in_temp331  sys_therm2               35.114 C  (sys-therm2: 35.108)
     in_temp324  vph_pwr_therm            41.534 C  (sys-therm3: 41.541)
     in_temp325  usb_charger_right_therm  35.084 C  (sys-therm4: 35.090)
     in_temp326  ssd_conn_therm           36.309 C  (sys-therm5: 36.303)
     in_temp327  vreg_rtmr0_1p8_therm     32.295 C  (sys-therm6: 32.283)
     in_temp328  keyboard_therm           40.228 C  (sys-therm7: 40.228)

2. Lid-close interrupt on TLMM 66 (IRQ_TYPE_LEVEL_LOW + IRQF_ONESHOT):
   not an infinite storm, but a tight burst on every lid transition.

   With handle-lid-switch inhibited and /proc/interrupts sampled every
   second across a 14 s lid-closed hold:

   - lid closed:  0 -> 856 in < 1 s, then flat at 856 while closed;
   - lid opened:  856 -> 1330 (+474) in < 1 s, then flat.

   By comparison, gpio-keys on TLMM 92 counted 2 interrupts total (one
   close, one open). A later lid-closed suspend/resume cycle counted
   1,169 on the EC line. So the EC deasserts EC_INT_N on its own after
   a short active-low pulse, which keeps it from locking up the system,
   but returning IRQ_HANDLED from the stub handler without clearing the
   EC event causes Linux to re-enter the threaded handler several
   hundred times per transition. Either acknowledging the event in the
   handler, switching the trigger type, or deferring the IRQ request
   until event handling is implemented would avoid that.

3. Suspend/resume and key-wake behavior:

   The 0xb9 suspend/resume command works well: the capacitive touch row
   goes dark in deep suspend and comes back cleanly on resume (0.31 s
   suspend, 0.71 s resume). Over a 29-minute lid-closed deep-sleep run
   on battery (with USB host wakeups disabled and local RPMh clock
   fixes), adding dell-xps-ec cut total drain by ~0.18 W (0.78 W down
   to 0.60 W, 290 mWh over 1747 s asleep).

   The key-wake shutdown from v6 is unchanged on v9: waking from
   lid-open deep suspend with spacebar delivers no event on the i2c-hid
   keyboard, while pm8941-pwrkey emits a short KEY_POWER press/release
   that triggers logind's default HandlePowerKey=poweroff when no
   desktop holds the power-key inhibitor. Holding
   "elogind-inhibit --what=handle-power-key" blocks the shutdown and
   resumes cleanly; lid-open wake via SW_LID is unaffected.

Holding off on Tested-by for now because of (2) and (3), but happy to
retest v10 once those are settled.

Best,
Liviu
