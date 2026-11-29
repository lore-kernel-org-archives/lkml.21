Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946658;
	b=t0hDWGpJetuUM5XScAVI4PeJw96YfLmz6u5HGaeEoV9L8FvqsfY0dkW3uGxPfobM23BH
	 u8zpiXHiYKU/maIv+qNwraiPlUcxyveXE2VwpEyiCJiE3JK+iKhB5xjuxpjkuxK2SLGxL
	 yh3xv+d4Goh6IqC3EmmDZ+l+uiiSWy1aX+0NuFsr5IAyhYAcZKi7gNfI0GYoOe6clmpQ+
	 oCgTbO0zvEjvt301buRONgUH3MyzGoEnwTlmIXcGb/71mUBGK7lVGOt1k0yXyPc3f6cCq
	 8E+QphAbcdtd7348ScKbRXATbtUbVVh6nwGGNa8AGcE/uIVEGw/+II/DuU7C1GRMJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
	b=uSfLdtnDSnW2IpWFAmye0JYN70GQ4SHLSh6QzbeN0OgrY24Zw3xSDXvFp/Tx1rbWSU+t
	 6DalWjwZZMmxRnio/gGlQtzicKmlHdIkC7SIZ9ieLBhJB41Q1sf1SSk7WR9GAH58P4paz
	 T5j2CEm7jb5VRkpuDyIePeWxFxJ/ZwatPuse0XlCGM+tTTsg6NRjWMueCZzWxfAyTIPAn
	 0dtOpiYcbgqkfOTu9rThOMwwYCOeUmGA2LxOrLGm4a/EPPvWbAUwzvj24SXJ1zqRZgqdI
	 eQDC/iJQt3x/poX7MgpBygqAUjMvSdDvXHaJJ2MqzY0XUHyuZ0rBMA21FBm13D2Bqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBD3606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBD3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so91384141fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946656; x=1796551456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=taZzVND9pMVVDHjZIePQzws0UCSogOrXrOFLM+UZpSHOn+rLGy7NVImGm7zWuEqcCS
         is7JuJd2etsvNJGpwHQDZ7W913TqQfSHeCKIt71qoKQjtx91QC57EBW5azaRCpiHZJ3P
         7xY5CKCzIlHOmldiPNVDtAuB+QnOR6aYfkVRBHrYBSUmuKtNXBYm2FZ5CPq7jVn7Y7z0
         dKzYZIjAu4kZf6QaHvqwe7BjqCo+JDZ0c8PEUQd3JhaWN7ZFV/IEdJlZv783ta/NUK1a
         0lGn1YslgtvFicHWfHrRbg7pNzO0buYpQXdx9YExiU5/GGrf6meC60eZfPg9XmkZZT4F
         ZHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946656; x=1796551456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=bIs9S1BuxLdALpKdkc5rv+yWRcz9XlaiyM364eHZn85q3nIOS209u+DQI3ezpRqDD8
         2f+q9SJA8WGvUvVFVXmPTnYVIEzdcvRQvxKH+6v6ObsdY+a+Ug5Tkq/sOc+ODuFzY8el
         w0aYx0hqpdd5BRuZBwK2qb32iir2m/mzwQBFnHvGeQGxb901b3QXpWYammIgcrk8jI+J
         eoAtxbocU0uBIpLhiA7QaE8OgfOIFf3bEK8LHt1PbqI60bba0ZkcX5exy8zh+cPaL/UE
         8U5cMoTl7PPiDDTnmOMljVBFP9B6+3JhuD+0H/ALoHRPFDgNPEQoOeGTM5Xc4TQ3aIXB
         kscw==
X-Forwarded-Encrypted: i=1; AL+hErHBWycl93ARkpqIxMw3y1JBuqty95saY2IiFZBG7IJdETNCYIT6UTTczln2/ED1DIiSdXfXOaHxUdTF+P8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SeDGGz1QkIZw9hsymqPH1AB1XLNPoqUkbM6feitedZ1FbIICe
	XkDnDQF7fooTYhU84wTH4mE5OTnR3mgxvwlBYsLEOhkp7u0UiLimjpGentaq+fRGH90=
X-Gm-Gg: AZFdTZcpNUm0c2BQ0TuBa/o1VabQ854rNW0qOBIItSQYe5dfM7RL+O5OeEpYqepCuHV
	NbR+6WA07B71h/I76eLhRQ74ybTabX5uYwkRVUjpo+AslSTrFdp7tOUd5+PXniEdGfNpJIQYoOo
	y3uGdpuraYAb6ZHoUHNVqvo6KqXEaP7zZvMh3P2gRyI4AO1+AzSCQ1GyqBB2gEIsx8wsvSOG0w7
	a/3MXYfhvaxpviX/cFLt2dD8VxPXtkF7tMcpP3ZbrRX2/m6COnQ6/oju+D/tq3Vta2ym5mBl+m9
	KinrmCf55RuYqGWm+JktDQoXoZyZuESUXJPJaVnK45fnOwd18T2g/6+/TltLrwedwtAl3vcVkD5
	IQE8C2miY9sgYIgkegqssHTExJLAJNtUJygk8ymHbWtdaUeiE6i+h6lsVtHYN30cG2amh+jyx/u
	sRd0ySV8NYDfKO0Gep3XdxePKPv3p4mBX7W3yTTFNHWnOAcBig6gTtBo9xWgvZj9YAUsQd9IwrA
	R2eE8Cx6jRk2npVGYtbJ87u/1Kr89qcAQgka5nOwVglzBBJ+4hVfWETg/RQD2NQ6fRbLt2IppMB
	7KaAyOAJWYbCCsrgcB7NrCAxIdqbvJSrqO+tGpZN1i1oygOfptcsOAvt7wRxdfR4ydmB3Vf+EBw
	4vEFPh+OVvSdOB2u6TENLr4BqmeAgHbO8RIWAxK7km77SWtQ=
X-Received: by 2002:ac2:5695:0:b0:5bf:a872:e73b with SMTP id 2adb3069b0e04-5c1b7c45af4mr8292563e87.28.1795946655562;
        Sun, 29 Nov 2026 02:04:15 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:13 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Date: Sun, 29 Nov 2026 11:03:51 +0100
Message-ID: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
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

As the original author of the aircable USB serial driver, I'd like to
remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
was last sold over 20 years ago and is no longer available or testable.

Patch 1 removes the driver itself along with its Kconfig, Makefile, and
defconfig entries. Patch 2 removes the corresponding HID ignore-list
entry and USB IDs.

Manuel Naranjo (2):
  USB: serial: remove aircable driver
  HID: quirks: remove AIRcable ignore entry

 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/hid/hid-ids.h                 |   3 -
 drivers/hid/hid-quirks.c              |   1 -
 drivers/usb/serial/Kconfig            |   8 --
 drivers/usb/serial/Makefile           |   1 -
 drivers/usb/serial/aircable.c         | 160 --------------------------
 7 files changed, 175 deletions(-)
 delete mode 100644 drivers/usb/serial/aircable.c

-- 
2.53.0

