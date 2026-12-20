Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768379;
	b=RB5YK8A2Pkl6Zi3V1DvweihMg7G6Oa8xfxTykuqQIz8mEjugcN/aGoPw+nEJV2Apq61X
	 QFRCYu/2HqJjzAGRarAaKC6K59mzD6NfE1uzbvQicAVXyt92wpF28T3WKMJ+DO3ut+6If
	 vZRn/nc+RS6dFwXoT0wlny7ij4HB12+y/pfqD7qQSk0UHDwM67G+kdgSVq28Z0AemXsrS
	 xXXDaati3G7Gqo5ycVszfQ072hTxYRbttc6w3CbcTHwx1gXu681VNFQfpUqdKUB6ZXkPW
	 JtSpHHRhlgrtNwGMAI+3Itx6iovF2dbENRVDM0LebzQAqi3UlzVhA7Wd3V6vGnJIYsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
	b=Vz2ymcQ+0hBVYYU6jWhUymP7qXdQTk2RZFN5Rlk8EvG1pkEIFZhKx58CoEmgkU6nRkgQ
	 jU5p7iPB5kR085KDLMSmO7SgU7PrKUYnKx+Kp+LKYJhXv3RVcSNxIVwBUL3GJYpL3jsBq
	 WF/fGWcvHm9uD11z5xOuUbAijFavpyf2QO1hDBX+PveOJLYuIh8ZSjd3Ch7TY96L8maOn
	 e6fc7aKkquXAu37FmePaqV2qtGAnr383izJnAF8h4gv29FcdYga/8j5Vxa9lKwmU9zouB
	 hPEznsfLwCQ0DNepqu/geOmti3yK12rO8XZq6nTGSN0+wOuVcfY68UFsbhVJf4ykTqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D446D606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D446D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c57aa60091so1012919e87.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768377; x=1798373177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=ADxJ0VPptMEfWxLV+6BFuvevomFwjrEm26XU47xKtU/fRuBhiXEEV5s9zraSE/qnCz
         W+l+hCRRQ6gQ3M1/wTby9e6nGTIRBmYmNQ+WW1PiIY0RbLkdpwqlZqJl9ty2w4vtmyH1
         riw8vL9p4XUNdfVfnMSRZKk46aUrDMKZ2XPY3U2K/LNmaJqT3BikaAFF9LTrNC6wi+wj
         l/jdEpe4w4939NW9jYlwje8OdgaKWVJGXfqNNTCqNfV03yuP9Y7kyi4doeXwsF+wuwl6
         CAJteAHyuFg0c0XejALC+gheHF+/pfey3zaeS1qw71/C7UJnK946ElwnhqmZrIfp48ud
         16Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768377; x=1798373177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=bQpsZCuGQ2i7QiRhVaLrcvZQH/Si4kozv5DrsesKZcyARzJF+iBHTZoFwUMWLKmlQy
         KSnluvRVj2j+dDCz16+NRD4ndLAeL/23nzwo+cpyM0S7epTzupj2YjIA06nzKk+mJT9B
         2gLsEMRalCo5BrwSQ7VBTpELDRr0TpuWXnIn47nxyVkbWK8sBUNqoxq3d8It0I3jCwae
         LXW6uFp7c+344xXHEQswjDQcnox8A+/etSsOiMDaEIxhPSqBjPKJoHKUx+xqo2Jf5y3w
         4x+y9iBat0HcFkGO8YOqb2vTKaak1yMjwOqTI1fsPlCtT8P1Nz9eQbZrss8EW1UDgc16
         U5zg==
X-Forwarded-Encrypted: i=1; AL+hErHzmOEOblpo3FRWuUFr4uPE4QaxNgywmbOPWWqlzb1DOQfi3i/LGOUeD/717i9ibsU8BBlZTa0Q+qfBnTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJOXUm+LKMDdQx2L9n6Kc6s+cHyPar12H3rBLDSIAQoyYz7KhY
	5OCZU3XAMypyCKnIq885fBKJaWh463CfLUmayH+PVehWUmYfDvpuE9/W
X-Gm-Gg: AZFdTZf29qRYXFVBkGj/MSPwEBxknC2jMKLaBp4WtLuuFvtSr4VhyWFKBM4lairQvly
	iCpB8O6IERPgB4jToTnmUkcIKxWlqjE4MEJEJ5P0L5KZRSWBcvGBaWqSegnNiic2IF/3C4i5gHE
	YSgFfjS7jrY3UUQIDkCKLaB80vRMvrE1SZ2y/liX8tWyux7g5V0pze32V8gw1iiFtxkLBzncpXC
	ik0m9PxHEaQEdNRGjyKT1PEdk0AZdERzddPM+um/5ypMFMJ9AhmIV27koy9Is/qUQktxrDdYGkE
	gFAKPHXDYvbTCCMUYFcUXZJpsYW7gFAa7l3C7UHUK+cJsdcG/ffVXvOzqOfep4j0s3nTg57zKYG
	a8RLT5XY+e050XbOMQljNjaBfgblZGtdBmqMErEUsJOyjjBMB6Mw9cxfSWabtkxnMMZHAj5DCA7
	C3F3FKHNsT6kOBZwShDrYg1BPe3OnHm3HG8ta205a4yUaRufv/KpX5YMDrQw066zIG1aqHm9MjO
	mwxi5vMApEzSMjGAJsb33BAlsNdrQi2YIPBG4ePyFRwgoLw7zNP3gKTRNsDJLaHfJsr4WDPTkT+
	du4jfeAJC10oXgAVfKw9vA+V77J28mnac6xr7lunPITvvMkrbriTGS3I8V1Wi+k3t9ne+13UV/R
	tOnWC+snSoNGWUIGeB+kgc7uZB5hdWExbCkYnGIww1dEF3wMz4I5T1hP/9zYpV56jNL9LqDafEa
	Lo1cadDJ3HxGUDqb92QlWOQWBtVC1/IxjpO/wJfSDn5MLwVs/5W8/V
X-Received: by 2002:ac2:51c9:0:b0:5be:4754:2297 with SMTP id 2adb3069b0e04-5c580a593cbmr832176e87.58.1797768376612;
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm900429e87.80.2026.12.20.04.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Sun, 20 Dec 2026 14:05:57 +0200
Message-ID: <20261220120557.3030322-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> VBUS support will be added in a follow-up series after this one is merged.
> Supporting VBUS will likely require refactoring parts of the SMBX charger
> support, which is why it is not included here.

With your PM660 VBUS regulator from linux-next (a56804a01dee and the
pm660_vbus node, 893c94f2df6b) on top of patches 1-7 and the
start_toggling change from my previous mail, the gen1 port also works as
a source and as a DRP on the Mi 9 SE (SDM712, PM660). The board DT has
pm660_vbus at 0.5-1.5 A and a connector with power-role "dual",
try-power-role "sink", vbus-supply = <&pm660_vbus>, one source PDO of
5 V 1.5 A, and data-role "dual" with the dwc3 role switch.

- Two bus-powered USB-C hubs, one with an SR9900 and one with a CH397
  Ethernet adapter: SRC_ATTACHED, VBUS on, the hub requests the 5 V
  1.5 A PDO and Discover Identity, SVIDs and Modes complete. The phone
  is the USB host and Ethernet runs without loss (the first hub in both
  plug orientations). The second hub also shows Ra, and TCPM turned
  VCONN on.
- A flash drive on a USB-C to USB-A adapter (no PD): Rp 1.5 A, 23 MB/s
  reads.
- Unplugging while sourcing turns VBUS off at once, back to toggling.
- A charger plugged into the first hub while the phone powers it: the
  hub detaches and comes back as a source with PD 5 V 3 A, the phone
  becomes the sink and the hub's DR_Swap makes it the host again, in
  under a second. With the charger removed from either hub, the phone
  is the source again within 1.5 s.
- Booting with a bus-powered hub attached: SRC_ATTACHED 6.3 s into the
  boot.
- A power-off while sourcing stays off, and the hub's charger coming
  back powers the phone on (PON reason USB_CHG).

On the SMBX side nothing was needed here. While the OTG boost drives
VBUS, the USBIN plugin bit (INT_RT_STS bit 4) stays clear and
POWER_PATH_STATUS has no USE_USBIN, so qcom_smbx reports offline and
discharging and never reruns APSD. The regulator sets 1.5 A once at
probe. Downstream qpnp-smb2 on PM660 also starts the boost with a slow
soft start (DC_ENG_SSUPPLY_CFG2) and at 250 mA until
BOOST_SOFTSTART_DONE (OTG_WA), but neither hub nor the drive tripped
over-current without that.

One timing detail in 06/12: each source attach first goes through
Try.SNK and back, toggles once more and attaches about 0.8 s later:

  state change SRC_ATTACH_WAIT -> SNK_TRY [delayed 200 ms]
  state change SNK_TRY -> SNK_TRY_WAIT [delayed 100 ms]
  state change SNK_TRY_WAIT -> SRC_TRYWAIT [rev3 NONE_AMS]
  state change SRC_TRYWAIT -> SRC_TRYWAIT_UNATTACHED [delayed 100 ms]
  state change SRC_TRYWAIT_UNATTACHED -> SNK_UNATTACHED [rev3 NONE_AMS]
  Start toggling
  state change TOGGLING -> SRC_ATTACH_WAIT [rev3 NONE_AMS]
  state change SRC_ATTACH_WAIT -> SRC_ATTACHED [delayed 200 ms]

No CC change reaches TCPM within SRC_TRYWAIT's 100 ms. I suspect the
gen1 attach debounce (get_cc waits for TYPEC_DEBOUNCE_DONE) is longer
than that. It's harmless here, but it may matter with hardware Try.SNK
also enabled in start_toggling.

Thanks,
Andrey
