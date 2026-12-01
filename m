Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135228;
	b=vKpw3Dwka00l5Bb+qcc/9aq1EI2JJmcoVplehHqS/zZ10nlqIoCYlBrtsoMSUcvrzSIY
	 kOBFtEZf10fORLlrpTknB13VkHId042y4xiy1YUSVLsAz4rHmYJwHc7Kaqa9EY7WfBCyw
	 egjMFR2TYwVYHWl7Qz6Ku20rfm8gG8uR9vTbOptCvk9SwJMSelpHoL9XgYrTFn/BgKHID
	 d7NSouMgoKXQ2xhAxS2z3c/eSmcB/pRkITh+uyaGLUh7iy+sqLtyaIP2bIWLC6y2FJDMq
	 qqCRA46KdC/N/4xr+fA1J6sf1vy49FjcIsvs+EXC8L7zie4bWlqPG5/jtS/AOSld71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
	b=qjOF8lI0qkw/RKWrcj1igEr5TBJuEu4ApOPCAZ+eKrdU5Gezvb7TqbPEEaCuwfv3MnFy
	 O4wctuo0nr0bNKGXWoX4mjBUBaiEcTiGDHf2OSNIuX8crzMKQJ5hpd7bgXpLvxdFfKZPc
	 2u84uYrYIWakgdQaAHrVPurRkujJi4/XH+PUuun6kEfvrHh06XI5in3dtSFqPm3tvhkTD
	 fakmfLxx/XjNwVQ3OdKUwK7CYgRr/7ACFExGpYqIAiiU8Os68UYEkSJRDm4ZgEU24STu+
	 z+OSkB8T4iTg56XFp1VR9yBoo2puQmxekpnhFCgUGeT5NFe1/Bgbwa9Hu0O0p4WHASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uEseRk/c";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E087606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E087606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEseRk/c
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b271e573adso5101218b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135228; x=1796740028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
        b=uEseRk/cQ4AqNrBOyRTobwvVOkByxsjM4PoVhRTmgPNsEWn9yROASw+BxEBno3ukCy
         5h3D1j5dm4bo//aDjxQci1mw1E3aII+uX/txSEF/zXfbrcYMxL+UYbF+rUESyou63zB7
         KYWPxLtCUpHG3Tk8p8vdyEBCQ7qOq7lonL4t/FD7R8bP8vDYBK5lmUhM0ZY2WlIwZNXe
         wQ7lq4tNtL0SpD2O0XHJQVMWr9Jit0SZBv+NeWUMM9P5coToQBBUyAGxMoU+aM59+65X
         USkmxxtqpaNYLS2BXc6LThG1V3lFFz6LgOpU4DwQNjMf5bEn63STFLxONVSmLW4N6Xl/
         Bciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135228; x=1796740028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
        b=w7EPbyma27GWC4GL2mWjE5/QuSuCit9S7uaVaZumpqqDjjF/JGwDVh1Rq28nGGMIY1
         gxzNBNqI6o7liplzrRjhRfVQL2tSU+BYF7QvIMIfcLS2+5E5p4AEORncr5uLucjBXoDC
         lRuq9qbLdYAcUAnlCWhmybT9/j5UasGH0T1i8sclaa5zSWN/Cb+6HrHmLuyuQE/fHd1w
         qKjqQiRRQqJiqKV+hHnz9/23ULqCP6cPi6aFcR40OnsnBiTnCd5iFn86L+xXQjtLqspg
         F+4NkKCeiUUVJxEutHQm+BKgcvav2Fck7BE+A1Pikd1/6f4H05z2le8ppDTDmAggKwcq
         CmlQ==
X-Forwarded-Encrypted: i=1; AL+hErHm19/layTJwO5yQWF+GbsFXZbewFGc1Z8BsY8Ov2kLLWGSqoWQQ5+ZnBWmZsJz8fjKmx8HkKySMIR2R24=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aDPEgfSB4A7Ds44XQLbb4iGcWfcUWquKgws5nqOy9aFeH13w0
	Ja+ucR/uuvoECO+byzDkQIfa0xwOYhSAi36UwchKJKfZGxKgpgjTaAs3
X-Gm-Gg: AZFdTZcF0UPKYQq70Kkkg8YE9x7Ud1iLFnaGtYfGUt8Nxne07bIzFOzZcVbx34EQoxm
	NOfrynmULd0z1F7Csq0/ASJ5x5NPSpGgo3ZUzb2ZIweJ40Tn31yDP50A1XiNQrDk3Mac5ZoSSy4
	Re9w7NE5GCxtY8GBlK5OJB3tA3wKau+R2qwYpN66D7Fr4mB3Yv3AS7XD4fh3Vm7G0x+uJpygL/f
	ciVbam+PDnRQB99LjG52sljuqFgXktpuZmrMNOfBXkbTntEC9YweaiIGeEcB5nSJTh6qbCuAqC5
	ooizQFn6DbYXY6JcoqgR6d97I8dom1nN1aS1nLqJCx21zAHoi5L2cQ4PaKi3aMHRfIUIJKlVI02
	FGZEffYn7Gdo+nT8DCYCVHIaIE4THODDNDRbxvgn+JHPZCjsQL3iNRQcoXjWzSR0BWbOhT+MHe8
	fR2GNJhk8Q8G+gxsYOUodO8EzwJH0jo12ElrvVFZcE/C69NTJP8s3Rz09hKBT9h49WrngGXn9ts
	jrVRkYIn7r+vBvIKvbZ8oBaGQ1ceZHwrI3AZ4B53Fe6xgLi2VLyVYJxQJjmt5Z71v2H3R5ksjny
	auQfQi+ZI4/BUwDXeXFx+ExEk/D+ALGHYceWWIZb5fbDXZncN2K/14/bn0sUALmOf0hgocVOGZA
	xG1pmlIqPfqpZP2OCcp1PEh1/yWJ+
X-Received: by 2002:a05:6a21:a97:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-4014cf529f1mr40274087637.62.1796135227384;
        Tue, 01 Dec 2026 06:27:07 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm20280798b3a.2.2026.12.01.06.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:27:06 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-gpio@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] gpio: virtuser: add a selftest
Date: Tue,  1 Dec 2026 22:27:01 +0800
Message-ID: <20261201142703.900902-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
Writing it turned up a documentation mismatch, fixed in patch 1, and
two driver bugs, fixed separately against gpio/for-current:

- "gpio: virtuser: fix one-byte overflow in lookup entry key show"
  (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
  test 2.3 reads back a 4095-byte key. Without that fix the read
  still returns the right bytes, but KASAN reports the overflow.
- "gpio: virtuser: report the right dev_name before the device is
  live" (sent just before this series): without it, test 1.1 fails
  with "dev_name changed when the consumer was enabled".

Testing, in a QEMU/KVM arm64 guest (KASAN, configfs-next 2e0fad9d2eae,
gpio-sim and gpio-virtuser built in, busybox userspace):
- with both fixes: PASS in five runs, no kernel warnings
- without the dev_name fix: FAIL at 1.1, as expected
- with only the dev_name fix: PASS, plus two KASAN reports from 2.3

The series is against gpio/for-next.

This series was written with the help of an AI coding assistant
(Claude). I ran the tests above and reviewed the changes.

Lin Tzu Yang (2):
  Documentation: gpio: virtuser: list the accepted direction values
  selftests: gpio: add a test for gpio-virtuser

 .../admin-guide/gpio/gpio-virtuser.rst        |   5 +-
 tools/testing/selftests/gpio/Makefile         |   3 +-
 tools/testing/selftests/gpio/config           |   2 +
 tools/testing/selftests/gpio/gpio-virtuser.sh | 420 ++++++++++++++++++
 4 files changed, 427 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/gpio/gpio-virtuser.sh

-- 
2.47.3

