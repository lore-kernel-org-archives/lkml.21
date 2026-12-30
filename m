Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622795;
	b=HcUcVQsE8vb9gLtcG6jlpbqLeVUSQqf42wvq04N8MxcO4VoRAC69RNWVq/3CoE5zwGhI
	 OR9CZ/dnRkdAoghoHcF2JgL2a4KYxH0LdSdg1RuQgBiIxrS/dZ2Pu4ON1+k92oWyUlnwu
	 /TsGsYKmU8djBblX/2f6TAh3Du5wgszcZUwcd8ZneXa5ENv+ScT3Pfr6hIUyQxH6E7zWV
	 jcAnk+GI6Mw37O+ntA3g6agJKehZa9LIVg6c+1xsxhaSnNKHLjmvi6FItf7bfi61ZEy1J
	 G01UNVsckxj0bxcpBAsyQQ5lCz4Ybk8dZM1Br9s7BFhfVXR5ab6Zx66kdhwKbiff4ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7EW6OrTLyfboGBuJXFjf8U79F7mi7UWHMq84WTA0rYw=;
	b=sRvrYykJAD9uQjxU8oIMTT2g90lT7fOenRxKPAI6fhxDluwFLgYp/1su+dDIOt1qHy1r
	 wus57ETPo8IOLLjyD+PQpB70wssONt6S3rYorDCEq+wKbKZ0bqZGZ0gO2JDR/RFWSp8X3
	 uHvuzR7sMlh5BuCxg1rSMghVADG0uSVMicjQcBlHkmd+4d2l4Cf0J4KpHvztBH4UgCmXK
	 FAa7uPrAECdz+YeblaHU5CN3usyjmK8kiM3N6HJ2QBisOc1BYRjpj1XdhRJqtKyEEkRbf
	 RfS1F/OgPhTSWqttIaNDg9PGhZFzJWSbn6cjpTe4mtUazxE3tYR+yC7voJYQaN7c7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tVXbckY;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B41606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tVXbckY
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so1519156c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622795; x=1799227595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7EW6OrTLyfboGBuJXFjf8U79F7mi7UWHMq84WTA0rYw=;
        b=0tVXbckYRS1YtLFDKXvmn3BA2eiWcvkmCLr/mCbs+32hks1XMjaqE/S9sxe41DEkNI
         YSm7vhGO5ZshAlr099Yr2zx45bw/n1EyQvnN7VeWF4a9rk2W/jRb50dAIrPkqOxDtIY7
         94KGxj6zb9Hee/cJr7ppRNF/eTxuhsK5bq/nBs7Prq3AooVPOo6loalA31jXpCeSyfg4
         IboX1CfHaL6PI6nHFv0bCS0QliieUELKa3kU3pvvMf51Cr2oUrQB4BmAWfMML0ZPU5fy
         BnhOCA8vWgqJo6eEqCCE1FgUYifqymbxtpSMdsrpte5icBFGRbdupqfSUp4FPYQWbi8S
         ZpVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622795; x=1799227595;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7EW6OrTLyfboGBuJXFjf8U79F7mi7UWHMq84WTA0rYw=;
        b=B0+kb8A+SBMyDj3BzvfI8GJS4Zjri/qtmrV9qx1lg8KbJ9IgEne2oTyFxYKOD7Y5J8
         X/unX+KjqAOpoLwxnUOPYD0jgRD7JHC0o+WyM0N+WA3kOJ0kXLlo7EIUgJJkZyTXd+bz
         KRxqghLibxu2N4jkgPAU+46IAWm2ApKiBTS1zAcIoACVLbN7SWcvUYdJM3LxsYC869Kk
         KbBukaTWXLLdfcic5VmGFHC+CE5rYSd7hxucxn1yesBW5+jT8WIec+7h6dq2qZgNeTSL
         4eH54N7n+SxQ/9Owfc5rus4PVyatf9Jc+Fhhr/Wp8GsZ/LqibQkOc7cFdEBkxVzIY30X
         JlPg==
X-Forwarded-Encrypted: i=1; AL+hErEecrTU5sEi0CdomNZaBSzCoRTn3RkcDNoE6UFF07CDQpKB4HgEm1s5msDXJfoFXNgkOUzUkHDPtByzlzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgIKcqIuKWsgVvCZm0MmFK0zfu8LnMNpayyWhtwaOQVtOPWpnf
	YLbuf8PfhdRSnQI0vlxWXYT+4t+9ByUS3Xghg56SAzeEIAMADlkuiS5YKZ8CYNETGSU=
X-Gm-Gg: AZFdTZd/Z7X5vyVYJDvHuOT1Epf/aimUn84yIeqLICi9H79CaS6fdGbiomVkGvJvu0B
	YYNcQLeuzkE5+uCJKcC7AwzNar5f3scbAOXItrtf6MQVRIJAkCyBNIvZDoVCARdqEJ5+P7ku2EX
	7AvOREE/kBQB+tvaMtgfqojAmfqt09462tmxTqtvowdH2/2e4kuxLEClPpbuuouMu7WEdJDO0zC
	jBHJt7nDkyHgfyfANFLkX/gb4+Gk/iTIxEoO6FUuivuqUsmMOUoOW60/vjWOP/9ZbiADqlCNIGG
	VSaVyKbWhXEmAB6aIPxCF4QsU2CI4Vt6U8IW0CkjoT3u04nfPf/BLVeZBLbzgCRRuVSh142CCQ8
	NbK4Gz9RDy7+tdsOuFwVmmVRxnIQmB6Be/jFPtAEP6TLPPfYfF/+Z4Qg/uE6JxKKg+CGYOHZ//Q
	/MOEZ4DS+vvemWbJlYR9Og8KmNMHVh0EuLO3frxtxS1+6to/uJfcYM6H+ngkEeoIaTBthFlQctM
	x2kHnRGun8bZYA/ZbIr2n0lWx08M3x7Dr3IJzBXHi3R41SUVKsEl5VW/TiOAU2edLrhQKQISCo+
	M2nIsWClennlrGRtGUehbpYwmlqgnNAQ9Siqqh3vW9lfmXrYjvwyVx4AB6+HCuBszLDTfswAWgg
	XLLqHzvDBAVM3N4WSLwj90jJphb50Cz7XKB0xe1CGbwp7DrjSB6pLPa5qTRP6ddSDaAEJY433t+
	HU7EC0JHHhr8iKlKQ=
X-Received: by 2002:a05:7300:8185:b0:38d:8b1:dd7b with SMTP id 5a478bee46e88-38d08b1e2a5mr34985272eec.16.1798622794535;
        Wed, 30 Dec 2026 01:26:34 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:34 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] iio: fix runtime PM leak in kxcjk-1013 and bmg160
Date: Wed, 30 Dec 2026 06:26:13 -0300
Message-ID: <20261230092615.60433-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Both drivers lose a runtime PM reference whenever the motion event and the
any-motion trigger have been enabled at the same time. Jonathan suspected
this in kmx61 while reviewing a different fix [1]. kmx61 has the same early
return, but its power state helper also tracks per-sensor state, so I left
it out of this series.

I do not have the hardware. This was reproduced with the real drivers in
QEMU, on top of i2c-stub and a simulated interrupt, reading
power/runtime_usage. The test kernel was v7.4 with the two drivers from
mainline, with the new default_trigger assignment replaced by its v7.4
equivalent.

Usage count after each step, same for both drivers:

                                    before          after
  enable event                      1               1
  enable buffer (any-motion trig)   3               3
  disable event                     3               2
  disable buffer                    1, active       0, suspended

The other enable/disable orders leak one reference as well, and end at 0
with the fix.

[1] https://lore.kernel.org/r/20260512120356.40839-1-m32285159@gmail.com

Gabriel Rondon (2):
  iio: accel: kxcjk-1013: fix runtime PM leak when event and trigger
    overlap
  iio: gyro: bmg160: fix runtime PM leak when event and trigger overlap

 drivers/iio/accel/kxcjk-1013.c | 2 ++
 drivers/iio/gyro/bmg160_core.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.56.1

