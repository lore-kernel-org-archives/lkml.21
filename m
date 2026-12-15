Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298292;
	b=CiVXRhG/Bh8KRl1YC5aVwcUYsd6Cow8C40qeMsl2h9stn80Hpa670uIMzU6TNHsAtlos
	 LBW7g6gRzU9ip2kzU2cjC6wJEBVbi6D7zFaFDSjh43Ey/r+qSaCTTGjDOkZxH9ZAkb3LR
	 wZe7TpPV90U0dsJzbh8qEeKluvYnT/iJ3iNI0IRTYrgi1bqZZ9qeiX82sKGDfPHu2j3En
	 LPyTW3pGT280hQBusBSQ7v5t6s8/5Ti59edsECNhNtlxf91iURJCccVcPP1exuYhn8ToB
	 LsVMhV9RMQVpEuIPJaCaUdl3TwXheDbxKJob7lmitLBM0j//+Lg3+DMvlozhGAJuP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
	b=HAwWH/a7Cb/ofL8STXLCmMi460rrm+lUeWASkIKTDncDOvOUtTqNcfxDd8Ub8+Lpn/nH
	 FvwPrBLWkapU7AdtJCcO/VWnq/wpf2Yjyd+AOE5uGlTK52FgAnIYKCDIdcrES2sKJzoRT
	 oEGpcHpfXg8xo+qluirMLieBM0F+1SquRpZ74Hbb0tCShPw3S9Y3jvJ4MAUzwFbUnRVmU
	 Ooi/cBmVzppq3uW7VcWqdwE0PknN0GlUZTctWZjWkYxIHkFmE0NDrb9nG0HzK+O0eB3H5
	 XzqCEc2J4omF7ddJkXBanFzTzMUZvJw2JpK6iuQWeGWG8AXfeWR6GeGU7f1j4o0fBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Py7ehcG7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E69606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Py7ehcG7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874781f6easo28609eec.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298291; x=1797903091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
        b=Py7ehcG7JqN++KQMlDyNJXzxvBPipUbVptq4qyTccEq+gDlO+3swnAVbWekgQBDXci
         838OyBOFexJiYLsXnS405ikInup3qQ5f1zyZaCR8ShDPYE6FKzn+jB4Sxff55qx2Zy8z
         2OX2ownMZS3YDiR3EliFpfTi7P54XIxdV050D6EDhfH9VzTU2+0RM1jf8d5U0M0guagI
         sAYTFY/wMb5DDCkbBntr52gX1ZXwP7hE2iCaHde9oqgyttA8Q4TzoYNhdHQfF9yGVS/F
         eaBQjGqpc6z2QamdEyAW1TMlsDPRYUiucNq1EqvbSOGUAA4G52K96wxEvKiYO1f3wcLU
         HnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298291; x=1797903091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
        b=MU/kWF7H4XSUBFsawcB3sQKVB/Q761MAoic+39sM/RztuDL8KITyqFE7ct3cXwbUBT
         Y2tHfwnN+R8LJaWDY2KhS47vJKJ/0yqu6TzA9noXh4Gd4QiX6vUxf38chKr9vBykOcDT
         rDzLCIKpv/n4XkQW1eO9JzsPHa+MMdJnFVQMjLPaLbgH8cC1zNN4XRvpWtH0dNjkTu9k
         Hmswkebi2MXU4VrpRFLoW+MaHCSCYMRF2oLsBxpyyj+VsZEROCS+0l88nKpfIZRJ2rAH
         Y1IHVHiNuZhe83gvijFp6IUupNHMfe7DgmF22Dj3CpiQW79tGGaMJG6vJ4JT6vM0AxtK
         LVwA==
X-Forwarded-Encrypted: i=1; AL+hErFeiGCFApzc/AgI37HZm+xqZI9y1DaU3keh+f8aDbbWrsjOkEngWowmUXSxkoX0edKY+4gssFNZYdoOn3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzjRmZGL0QuDEAAJ/Ll/6NnWiVnAUNCpvnp9B31hKNN6l9oTlr
	kjs5A72rlEoecq6A1VREXLeoIzwHoURuSVDF7kNol+lX06UOzWKJekTp
X-Gm-Gg: AZFdTZca+gfaZYANSsFbtbnM64jbTqJDXis3uxd7rDT0Pvoqz8A2x5k6+lYOoQirl9m
	/wpvoTjVNrVPkKLMmKGp4/a7PfQBw0I+PMIaRgIPW0FLRzVtq+XozNRgGrpf2ChJQQzcNPLCj8h
	h9k8nPpGaPDaO2Vh85tjR3B3bU0Vdq1H/ADpU1st5rfBsp5PISoaucVVbvoRvshLwoTm4FAlq+t
	vogYMPZgNWUg4PYYoknAP0ett4+2H2C68xRCdfKgm0T7oftQFtY62tXAfidjRyCrElAPVND5Fgr
	P70wRq94PAPTGpQ0K2vBd9PHKhSAehiBh5Hq4DITmDn+uxllBormbeJ2ygiEC8Y0bPTlCG2dwh+
	INC8CF897ISZQZe/UIsYtc7fVoWbTndjvmR7BJA3+ILpEqQ6d8ADJu/kbQMiD1uNXfk/saN3N7J
	le0/HtF6bx0p0WJ0GLVXNxtCieRKQP+5WsPCezFfIRU+5NLCfzIEfnEluSTQu+lM7LKmfU8MTns
	9AibAZsahygyQdNonunhdHU0SpNFzd2ygNVZUfv8BRb7bMuw6xTTLbPF+8BZkUpD2/3FB+gzegg
	+nAhyXzJ0Z7wdDJ5oDLXjYqGdQouUuxZe8ke3gsQ8WSrOvZnsOVZR3/XLn779JozSL7knsxaCsQ
	NiXYmeaJkLOYmOKj+Ci2yHy5msyE7JGR2t/I=
X-Received: by 2002:a05:7300:f796:b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a43c0b764mr147838eec.2.1797298290665;
        Mon, 14 Dec 2026 17:31:30 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm852091eec.11.2026.12.14.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:31:30 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com,
	gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/virtio: do not release fd 0 when execbuffer setup fails early
Date: Tue, 15 Dec 2026 10:31:15 +0900
Message-ID: <20261215013115.46587-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
References: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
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

Hi Dmitry, Gerd,

Gentle ping on this small fix. Please let me know if it looks fine,
or if you would like any changes.

Thanks,
Sanghyun
