Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667342;
	b=x7QBkrEF4+g8oiDmYIEWrozcvBotqDYSCcFiyQQcUppNxoLN3V3h15q7u6Dh+n6rHG59
	 XC/Y9teGYqfKBgNxvVzuuHsAQKCdB+ZYchvAsGNBZ8bYjKVo5mpVAoTywX/rphukPXGoI
	 z5iHT0O+0ChgxYgqhYr9d+X9KsfC2pYV75MUacOPy8lb/VG4st5i95eR++/+xe0ORzHwd
	 p5XwYlYDb2tyGWinpsQO9im8pieaFOnoHJcAkQW7cVlANmW1PYFaqm97/jAhXkMiCVU2w
	 QnJaZNHFIPvIxmf5sscLZe1dfOksbqcHbnXRz55nFqITIF06lFsBVBa/506WuhwDmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
	b=xw8/if32xiQD/V9GuQvdbfSB0ANLUzJad7+zdhwbZovgctLJSe/a6cQ8zDo30l0DJd8W
	 +i3Oob3ojWpRif2qbhmF/MPlD3cvYOTJvOvErE0mNJFIcLFvJ5ePMxYYOZhgL7uTE/kC6
	 9FWo+TgsYHR47lkfPL1AfOlj6ZlpFEkEE0W04+Xu6Dlg3i2dt32WPV8Rv0h53kif5O9AK
	 rpqDQiBYHJyqd9VqnZDGwAHWnqkFxrfFqkG46e5CytWBNReFJSwR1imteyzmwbhRHTFnS
	 OaVDzGjybaOdlRgKBEagUn0YKND1YwPhc5kbSwrkgXKyiPsOy7/aozFbpZ9YtWYHngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mIF+/MMH";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE269606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE269606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIF+/MMH
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so4791296c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667341; x=1797272141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=mIF+/MMHD4Ea5xjrfR+l2M+l4JTIY23KWVhXsQwQwrQWjSEpyGmX+gR+Ftkjcy41NK
         sf7/FvmtYMUiELtnF1v7GSzUIadgsWNXVUybzZ05ocEfcZNGaJIRCHCHQ9AvbE3rO5t3
         X1aH07XcLuJoN8+6FVvYhuF+jPAl4fcmMOmtmbxQftY0lYprHuKI+4e8BO16mgzvrcja
         Pwg+JW642TCRdh+swNTMidGQslA4cD+Zp9kBNgQRz9SH57WU0y+zELkFhXM/lWA0Bjya
         sFxi6FiIGsMEezybtF6DhQ4M6a97+GmjvGzeKop6bKV/M3dgPRMZs5QnxveTdY36AvDz
         85Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667341; x=1797272141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=zbwnxybf/R5YR4/IryOW1XZqlGevwGu6IZmTSkFoB6HSBgIx7cy2l7ahtEEL8e60tG
         VXpwEVzgEhCVUvccArR2HJuUSWo1SXrXjtmPuKbCJPaH4XG1mdruMrvb5H/C5fZSlYEQ
         PPNlGoL9UYmfynn3of2SzRI2UmhuyKRyKGMu4vIIkC3KF/hPSgvbJv5dAHN4bBNzTDjO
         OAW3As1TxCjce+ZD6Ql0WCiFdr40kVLlzkiaoviPVNyZNe8l8+VaTp5Q5jXK5r4ejbed
         l+leHVNMQQcTapz+N/EPEgbQnZPMw8PVheE5ojWUQKi2W38QWjCnxvQClF6i4RQDHbxK
         E/YA==
X-Forwarded-Encrypted: i=1; AL+hErFE16K/8fHYpcZdb4lyQznuLiOh5+DtYvTLyJh/J6AuxwF/YBkzv5QkEwLYFdkQFsu9jScYON2PCoQgh74=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BX5IfiTGfVyCGNxq9GV8FOHpvaszLRWNbIItiX89J7dbWg/Ye
	d7jbPmLvuIsRJZ298DTpvBDMJbofyrzv1vyYTveJnTmYG4rn2wgqOclq
X-Gm-Gg: AZFdTZdF23u7NHXs7JA4Zwsi2Iq2/WLa768o7N8whjBzj/fcRsNd+5MdjOViP6PR3bC
	mrBARlTBct5NtHTHAdyUYGEMSHMlqjLnTbFUvFzhMz3valGaSzFEcqDiTiLIZR3zYnEu+ghk6EW
	STpH9ZbwPSy908nyBYI82cybkzLSDuXz1/tjjcqf2ieqlmxSEThejXb78zqtvRA1yFnv5Vajrgv
	p9PWUQm+UTlSKhzp7ASP0Yt7LUYSqSmcekMDD6fzigW0/RrjfvqTDU2gfDD4DjVe3SDkewekuV9
	uj3+iTpuEii2zXZHRCQOX+wi333Nm7JWGzvt8WrgYQ2zdQHfBw5Glmtwz7klVOvVy01SG0Lh+ep
	WhibmMvyQMsNx23RxUiBgODCDP2W++rkWcPyvQaB09GhLvWUbtVmxxd7oc8+UGkHdyxUs1KSp23
	GEuPEtH6rx70hoe5xiYI8bP8eNKig3YP4CDOQV6iaasrUmsFlKbdJXurheFNRYPseKJFDcau0ik
	yKix/9WZ18UoeicBwOMDj00zI5EoBv//qWPxVxIe321KRX5JO5ykzXArUWgVybe1i0RGz9LQM7f
	ZX/cwOWGixbUcClDufstO21SGrixoNJ3T9Y35wSHx01aVcBjHkjQ5kztpytOegnTeew=
X-Received: by 2002:a05:701b:281c:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5d70647c7mr9785279c88.4.1796667340621;
        Mon, 07 Dec 2026 10:15:40 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm35471925c88.15.2026.12.07.10.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:39 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	linux-usb <linux-usb@vger.kernel.org>
Subject: Re: [RFC PATCH] Bluetooth: btusb: Try the device lock when the CSR quirk re-enables autosuspend
Date: Mon,  7 Dec 2026 10:14:57 -0800
Message-Id: <20261207181457.3668122-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
References: <20261204185010.1687331-1-praneethb2002@gmail.com> <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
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

On Mon, Dec 07, 2026 at 12:17:58PM +0100, Hans de Goede wrote:
> usb_enable_autosuspend() is just a wrapper for pm_runtime_allow(&data->udev->dev);
> something which the btusb_setup_csr() function already does a few lines
> up without locking and you are not fixing the locking there.
[...]
> Arguably the whole comment on usb_enable_autosuspend() needing to lock
> the device is bogus and should be removed.

You are right. pm_runtime_allow() does its own locking, so the comment
asks for a lock the code does not need, and the patch fixes nothing.
Checking the code behind the comment was my job, not yours. Sorry for
the time it cost you. Please drop this RFC.

The btusb series "Use a PM reference during QCA memory dumps" relies on
the same comment, so I am withdrawing it as well.
