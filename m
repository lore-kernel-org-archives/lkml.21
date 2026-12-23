Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015903;
	b=I9IzHmodckQ3hjri5CxCGGotHkUeM+04i+JPro6gnMIlJzhz3Si1C1ZRN31yIIRnJ5yz
	 tfOrC2ckRPi0rIP3MQF+jLFZU3d21te9woAC7R70f83P23y7cUBX3B+UT6PDkHl24eS3h
	 RH1b0O3H75QEz8glAGCQuXOMkAg3bfDsdw3rxy4H9vBMHcqAZ1A/9u/o9V/jaCdqPID/q
	 RCQOXHWzAFWQcDOadvSmLIwGnkZ0zDfZqZ28dhQhCaU8N2dddMTl9nmrcx+nYLs+jmQht
	 oNjNG2Yf+qsV3Y+uyplQjFog5clETRwkpNUGyEK4KfzsQE56ow7SGQn/hyWB+PjP5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
	b=nep2i1wZKVDgUmJTxdDfRVrF1ALPufVYBNfDT43jtR02jqTdyrjcpvtNE0bvRFRum+mA
	 mNhFuwmxwu3EW7igdn0dgk7z4IczryXAl39+QLoqOm0EIR+460Bzru8XdutD0ocWyqVMi
	 jy5g2VH17LsoWx3Ow8QVDrDrqSIOVcfMeoaIeudeUzK4/YlEq8gi4U7ByMvgBJtA4IU4W
	 rWfqvZRG5CUxP6xeQDunKIjxIsiWeWoBNu4s1CjoKVe4WTpfTqOpNRvBTigo6lp0dFA0l
	 DBSUo66QHW9L3YB7tnbxpKNNJZMgW5oMBzcN1G+p+pKP1SoKVzmEnxpQmj9eRAx9rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyIxFwAw;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C65C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C65C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyIxFwAw
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so11285095e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015901; x=1798620701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
        b=IyIxFwAwigFjQgsB0HknRuOU89keEA4pTMJbjc+0yvibN58Gf+3LuGsNssdDbk80Gv
         jr/THH5wEYK1HcTj460UEUC3/caIEkcrSdCP6WMN4UDnpXK9JYoAx4D8EfoQF8pCpi6O
         T9Sk5krs5p0o6UArf9l2s78FbJbdUGErjuoVVUP3z2KCCaDl/TrRthS5EOKgWz0JZFc+
         gNMKQCKNZkjaHAqmw0QLB8GmL9ZpWyvMs4ZGiJ2Mc6vgnJNGtb9Yp3tA257ml5xV2Qjo
         hcuncjeNUy2BvzI6XB2NYVyx0G3PxcfHhkshe7r705H84zEfNmjWavA2d3AESbcxhTEN
         7quA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015901; x=1798620701;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
        b=XstBggO3BKQm2GyemZph+Kl1hwmueoN5ZfqhRrvj97gb3iZbUtoQfftVrjb7TF1ACF
         6kjk56AIZxfwpToM8SOqYVOlWIiwutCF74/wvMqyfRqC5Uc2QP116nAOm/wMuD03tXeJ
         oBVOLL28EpRc47XnfVIjS9QrCX7IMxGoZ298xBaPOBBqenBxeSweMjh5dnZufgvhzQoa
         /5UuS8VUwVYFvkOGYoie3FVfF0izzRsF0K7zehXfeTVwlblRbENDp44qBO93fUkNRf2w
         difsazj8nziYDDkY7tJEGr5OkJK+/KJEzFm5pLh/GxS77IvRfl9Il0q76s2SkgQl5KXx
         UUEA==
X-Forwarded-Encrypted: i=1; AL+hErHtRVsNOixYmvOu7de6GPRhpQ5WzXaf2tAAo1OKOAKLr9q/5n9kT1ksIgayKIq71icPpXsOtlKnNDpiJ+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4l1DHteI12uqSjakzzZ/uX/JM41GbceUO9vsPDkitXC4QUMt8
	Csh1p3QX0Bzk7DHxz7WsC9sUhwC6jCDxk+Ulzc19fQrdQAGlXn2fxD2K
X-Gm-Gg: AZFdTZd5A6nX3Z1+oEqCJY4m6awbyXG4kwjMaI/0KO7paBSmfUHngbDdA4/vEd1xfWu
	fGUEyZF4e3ypfHv12E72AL7ayL4D5mYmca8O9TseOIjTY+UceqETlB4mzo2mrZ2Rrnk3YfYze6H
	Fs9MhzVsl5aj3NLhsvHQmfJQsZIvb6xok0MwnulGn7LwlYOXt6V6bhpT1XEcf0Lgj0Me0Npqz2j
	OWFxzCFmP54qF54hJo83efqxgcQ1/qcGoMNQ+3tPwrUm20uX5z6vKfpap6fl+puu3XsvxKlkpHA
	XVIPzytcFhhyvOgsbojwWnXMVVZeA936heuq0VcWB79U51KyQv2YFvXPLWTjhWSR9EFkzfmHwTI
	Vw9ZE1zBZRMa03S+w9nE8skH4ZVz86B9bOFk7e/Ms+zTuWgP4ExTP10lgmNe3qSjL0Wqzxj8YPs
	GrPB9F912LhkZCHD2IxcEKQH9Zm0lacAEppwiMlPC+Dem+vdAlKlikxv0VlEkVwxL5rz4E33xDW
	jVSMzopWIsGctOjlOK9SctGAS4RUJn41fJQ9Dvvc/n+NgwAgrZqdN+PIObILecK2VXyDEJCF2oE
	1g7FlmINzWZRL/a6a6u+NxK4Pr5DY1l4/uEUmWo4WhU=
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id 5b1f17b1804b1-4bdd2beca89mr68223405e9.0.1798015901351;
        Wed, 23 Dec 2026 00:51:41 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm353984025e9.12.2026.12.23.00.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:51:41 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Wed, 23 Dec 2026 09:51:25 +0100
Message-ID: <20261223085125.22580-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173048.5572cd6d@jic23-hlaptop>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-2-igallaecus@gmail.com> <20261222173048.5572cd6d@jic23-hlaptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 17:30:48 +0000, Jonathan Cameron wrote:
> Any idea why they are treated differently by hid_set_field()?

My guess is that it's a historical leftover. In 2.5.4 hid_set_field()
also checked the logical range for both signed and unsigned fields.
A larger update of the USB input drivers in 2.5.5 [1] removed that
check without explaining why, leaving only the signed width check.

I put the check in hid-sensor-hub because changing hid_set_field()
could affect other callers. For example, hid-input passes LED values
from userspace unchanged and ignores the return value. If
hid_set_field() rejected a 3 for a one-bit field, the LED would keep
its previous state instead of turning on.

While looking into this I also noticed that sensor_hub_set_feature()
uses cpu_to_le32() on values that hid-core expects in native byte
order. On big-endian systems the new check would therefore validate
a different value from the one passed to hid_set_field(). I'll fix
that in a separate patch ahead of this one in v2.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git/commit/?id=d96835d3db3de50bd63fdce9c05beda41eebb9b0

Regards,
Ignacio
