Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067626;
	b=4jp9PBNWFMNHi/hBcVRcgBpCJMC/GpjD9SFungg7cEP80MZcalHltxba+aWwI1dvoseK
	 IXePEXCrnqM+RViYupbv4yBLMmw4sVI5h4P2PbEphJm00DF6pIzhOWeN+iExM9m9BzL0L
	 qeR5rEIIqz8Ya38ycy36xY1HUsplO5piPvPOehuJdzyFN1qfjZiW1bJKg+TrJK8CyjOcO
	 Qrf8MlmTQAmk9mShWdyD/bOsOt0cuXh0OKp9AoJcCV3m4V0iy5n1sg6TcDjTzErKfO3uO
	 r0xw0Qk4dInJ47Vy6TSApst2nsw/TMos7rQFy+2nIy+Lgh0q7f4PkFHUDtNnGxv0MiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067626;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GzpzfRl84QEY4JxvjG/S0+82UsUtI5memqi9U48Oax8=;
	b=05MvP6QCyqX/1LnjPcKtE63RanSUkTXBY/lnV+dYCrIK0ygmibCWPgZiY9DFwu3HbJGU
	 RYEFSOFVRHojpEawYLYvsB/Uf4H/1D4na8K9gTAkZ6Ct6HRUzAD/kbAHJguBQCFPwKkCJ
	 FTqJ7GMZeFL+k9c242CAuFSULuROF/4jSzfhfVHQRxCE7E7ihzmsWGeMekM4RcNFad+RN
	 R0sbjxnEIWf64AMbf5luPPQ00wGPQrxixO8JxMFfMSENbceC4SEtXk+MnTpr0LKzXyF/r
	 tvLLkGZllxeCsiUjNlaRiaXuUSCUdbaGkD5D4Ghnv+CuIsRz8OrFkYkpcf9gL7nypGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qp8WnTo0;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9716D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9716D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qp8WnTo0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796067623; x=1796326823;
	bh=GzpzfRl84QEY4JxvjG/S0+82UsUtI5memqi9U48Oax8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qp8WnTo0HyGIK9QozVyuaG1VNk7S0mwerWWeuCN3H97SY4vUz2mrwOwXpiYQaar9r
	 JBRoHASZoXcpki/cc2RCge5Eki1nnl0bIwbqDQWey0r6iGyn7YlMsHSUlahPuYLgqu
	 sILXlf6hloJ3JvTL+tuXbOcn6/1WO7+hpeJmS4on9iPl4Mwtmn+NIao+lZRB8U2b81
	 HgFp4fpCxIyGKJHs/ei5PzyxpA77ytvP1IuYgviP/1k/VVPwCtFhIGhheYRn1ot1Tj
	 HD+OzgK0HKnmDkPDHhOrNIQv6oytSieT7Kf4WzEKCBnEyCPtecoKGYsk3nXf+vx67h
	 m+KyAIngnOFGQ==
Date: Mon, 30 Nov 2026 19:40:18 +0000
To: Ping-Ke Shih <pkshih@realtek.com>
From: Ahmet Zeren <niko3x@proton.me>
Cc: "martin@rfdeck.de" <martin@rfdeck.de>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries and bandwidth of injected frames
Message-ID: <5rP7Ap6yfScS4XAuA7to3QnqHqqYbXxeGZ0CXo21RTDJFZw4djsZ7vNqH-dFoe4A1ju1ocujdOS23IlRaT5aChSpMiyL-NkJ14nh2SPCZpM=@proton.me>
In-Reply-To: <b1f7af4bef0c44d2b272a9c311d0f68c@realtek.com>
References: <20261127161943.Horde.JkGhYA0aQ3kFZkRWztLNi5H@mail.your-server.de> <semDCz-DacL4vKeB_8iKu6ZwI8pQDusEK2fvgerTJWRkQ1MAxvs0nX-lSJviX_LDplBuBKniLMaMy9FtGH2_EkckFD-LR2YY6pPSPwrTCk0=@proton.me> <b1f7af4bef0c44d2b272a9c311d0f68c@realtek.com>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: 93a7c949514ba15f3a73a6a80a6b9d54e40adb23
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thanks, that helps a lot.

> bit[6] is life time over
> bit[7] is retry over
[...]
> 0: TX OK
> 1: retry drop
> 2: life time drop
> 3: mac drop

So Martin's 0x80 is "retry over" in the V0 report. In v3 I'll report a
NO_ACK frame as IEEE80211_TX_STAT_NOACK_TRANSMITTED when it was sent OK
or hit the retry limit, in either report version, but not on a life
time or mac drop, like Enver's rtw89 fix.

> I think so. Don't these work?
[...]
> By the way, you can try 'fix_rate' entry in debugfs to check if it works.

Thanks. In Martin's tests VHT MCS8/9 didn't go out on the RTL8812AU,
neither injected nor in station mode with rate adaptation. Martin, if
you have time, could you try them in station mode with fix_rate? That
keeps the station's VHT rate ID, so it would show whether the rate ID
of injected frames is the problem:

  echo 0x34 > /sys/kernel/debug/ieee80211/phy*/rtw88/fix_rate   # VHT 1SS M=
CS8
  echo 0x35 > /sys/kernel/debug/ieee80211/phy*/rtw88/fix_rate   # VHT 1SS M=
CS9
  echo 255 > /sys/kernel/debug/ieee80211/phy*/rtw88/fix_rate    # back to a=
uto

If MCS8/9 go out that way, I'll set a VHT rate ID for injected VHT
frames in v3.

Thanks for the reviews on the rtl8xxxu fixes too.

Ahmet



Sent with Proton Mail secure email.
