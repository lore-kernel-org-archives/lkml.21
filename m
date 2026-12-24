Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076827;
	b=X0AdKsigpHnRBQDzaZCQNwwuPwTPLJq3+wcolNkp1MOipJG3lZfMSH2y8NqbMk82Y4J4
	 9Dq7O3VLWBEmZYIOsQ/tRHjFC28KLZFQi+58Uq7jrvulflqcWxuEj7JRcTEF1QwO9FEkW
	 tP2TXQForr0YzyXY+NGR86rO5CdDrNV/wz7IqcUvxtzIuRoWM1IjOSIlF9BsVhLgx5gUF
	 AJyEtuE7TpR/Zm89eM66Uq/0qDN8O6CO54s9tF+VcsDtDqD0wdNdQ7KbLFfd8uEhy0yFe
	 IsoyXxzfJoiaCWJrcdyt5HFLnfZgX/cg4eyx8sr00Vt1DXSUQyQGC/MJiQMiA8ZZZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
	b=RnH7oBlzjNTLWEws2QjOGTpa0uuxINqXwbMDrJxEX7lx4a/hs4fOg1cW5sdqblWAZ4Ht
	 H5n7w0J7KpouYDIsO/12Pbt49t1cu6nctXicB0K5PMWUVk7C0QK2SmuWJ9SZSVmwuEejw
	 cAORBJrCBNDlSR0Gbe9Kt8Y3QFb8CzuFSNONKjXMqBgRrro2DCHogxzl7rf3Z9Gh98T9x
	 L5KRKl2QMfAfUc/7yRdNeoChC+684ao2LnROkCkByxV5JYAZRoVwZm85eSFPkOCfnVbrT
	 G6ZHNxnmaXmck8A4qrvGGxR/gKi27W3W3OwZcg9vRNL71mLbVFnVA23VjecY2KPwa7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DA9606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DA9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so22247645e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076825; x=1798681625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=GNBd1uxijjmWfTRk+DKAhLPM7JBGnn4V1SU9i5iOQX5sokW7r/fwy6CNRr7vRA7yX3
         vEbVLFYJDnMRsTQWywe/c1qmw+Iv93O2WOvbdtI/IOhIzT8VqbNx8SIS/cnqvXGNjAd8
         oCp1zH9uxo1aXheJ523tSi/vALddNE9T20KODEp5CHkJwEvExNLSj46ONi9MbgtlkVV8
         oljDDkiO0iNUfFz9PCF9KK63FJqTQ25TgB9oOki7704X5nQc2ikhzURTTtSupFfMlTIh
         QyXsBozAGwqDXbMB5yQPCyKpaYlDCXZjTkOVBhWJYoBQF9YnHxk+yBQYe1BLzhTqaTo7
         bMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076825; x=1798681625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=Ild2TEyRKYxhBfiKzYwxQXNZUwlJF67TnKN41h69FmqPlbKqziVt9I9EB0dg/eUA6S
         hReGtyni0s4wcbGTeycGIPtVo/9tHLpAPZIlb4K1Q5N4JFLIym4VYU67nR8aBJQJLHqt
         YWLM2tJvm4TlQXbIMDG8zql48Hb8tKuERoXQk8D9/qNBPDgQUXV1cHgGnbrebTtFC7pk
         gvDd8fL0X9xdCq2FHsMUEPR0fWD80N0/xovHQacnB7qc0EUc9QKnb2VVHiRkN2Ya2rnW
         /yLbJPa3ew/Cykr6h19DlKq7yphWztUukWUyfSLKoKkaPwne7D4G0UACdTJV/YADRAp2
         VlHA==
X-Forwarded-Encrypted: i=1; AL+hErFyyXf43H7V5WY/OhsobzjRMyf/28/z+qkUExIHBghBpGKQeG5xC/o29phOBJ+Z2YgXHJK7T/tr0cVvxp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp9GIpzuGUfelOLC+t8A2eaH5SJxq8gkNH+IKLNL8Pklrs7Vsg
	TJblpKRf27eOm1dvu5v7hGVpBiSgflAWkB6cCL30v2LxUbXMouqpa8tI
X-Gm-Gg: AZFdTZcKWqiDZBA1fxq7X5sjE1Bi2CrHetMssmKBh/XVfaeOefMKTRM5wo9v3G8jQlj
	5lycb9R/yneNcQWST82y93Pfwe6Fl8UK3CD/y9kbo5nkc4YSgqyyQ01UmbJsGQ3IagwFNx90QfE
	TcN6AHEcwP3qMGRAwqH6aLDSzJQe/HO0FBsCzB9g1bLNDiL7vEwybwale0eMKbg9LMBrWu6bzxn
	HAnUyMB+jdmyeh4J/LYu3eMvU4JqiFiVQHGT13kIW7D9YL2XbmfJ0oBKxOL4Bwr/UI1AnNbn3Fh
	l/he0FsPfyrqw/wr6mSgHF5Z3BzEyX65n7c0X4a1kU3zrh9iMBr7Xn/XyVNEPT8wUSbpAhx7UkG
	4bsW21ZZe6dM3XFW2/Z00WWxrWHOyIebqIXTjTZVr7gPVG5jijXhy/oMaU2ftDYhhRnhDCMB0Qx
	CxDcYyL0B4Tl9L/wCwLT0L+gb7az1Co1N1QKhrogrNesPLUbAhZ1+qS7JRbGf+5jIraJSvDmKgi
	J8O53CZ8dew68M/qo3nXD4BeEdzpksifRUPrpv08UVNnpGn5zYSUQ/eI+ze45S0DBObepTprVRh
	BSMI4ihM9IgJhhqSVc//sAnyAmJ/LKnVHkMwaPjrYHk5+4b3dSB+mqKckjHCJcOGNq7lmvVkzER
	Oym/K+m20DkI/QblPVZM=
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr108936325e9.35.1798076825292;
        Wed, 23 Dec 2026 17:47:05 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm89217725e9.3.2026.12.23.17.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:04 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mingxuan Guo <gmx472@qq.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Thu, 24 Dec 2026 03:46:54 +0200
Message-ID: <20261224014654.14247-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
References: <cover.1798025836.git.tvlad744@gmail.com> <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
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

Hi Paul,

Thanks a lot for testing the series and sharing the QEMU mock setup. On
my tablet I could only run ucsi_suspend() from a debug hook, so it is
good to have confirmation that patch 1 is needed with a ucsi_acpi-like
suspend setup too.

I plan two small changes to patch 2 for v2 (after waiting a bit for any
other comments):

- Keep the cancel_work_sync(&ucsi->connector[i].work) loop in
  ucsi_suspend() and clear EVENT_PENDING when cancel_work_sync() returns
  true. That preserves your commit on kexec jump and /dev/snapshot
  restore (where workqueues are not frozen). It also avoids leaving a
  stale EVENT_PENDING across suspend while ucsi_resume_work() re-enables
  notifications before thaw. I reproduced that with a two-connector
  mock: a change on the second connector got dropped and was cleared by
  the first connector's ACK.

- Drop WQ_MEM_RECLAIM from con->wq (leaving only WQ_FREEZABLE) to avoid
  check_flush_dependency() warnings if partner work flushes a regular
  workqueue.

Your results are for v1, so could you run the tests again on v2? If they
pass, may I add your Tested-by?

I agree the canceled ucsi_init_work() case is best handled separately.
Do you want to send that fix?

Thanks,
Vladyslav
