Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229059;
	b=qrR3ZzCS4weoJBnPmbBPVzU38ynxBA6MXs0LF7TSif/sBXtdZEzOt5L//kjHn9kODX9k
	 v5kG4EhgLn22cZfIo1pYkgsTaelaK+fBYi5fZxpI2T3eGnLBxRzRepOBmlmJDlWBJyCns
	 VASIX4s8uFTlpQiEZ4cH2a2QK2TBFlJdiEV5ujO7RGWzkiXv2yBsJOtsGwfbpQYN3trp9
	 lKtfQt0vfaDpVNRhxjbL6PLhSGIfIb/yxALGRQ/KKehdYTtbwMJvxiADXRGIFVt5kdn24
	 ul7f4cdHM+iEY4s2eWhQ5MeJNWYAyNRAHtmqCq5Ci2t3LvYXOP+rmugcfyKn6VlWbQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
	b=QoOCAOTY9yYAnIIYY/VbPtghB4NhnlPRhTl+yL+UkTan7bzuiymtBFmVaEjirRwPD16B
	 hFyNOYYdYxF5xeUCrATPiDNOCEA9qcFEzjy/L9jP35At7KXMirlTM9Yr9CVEQ5AdLMjr4
	 shCvPg6M8+NyU643QWut8wU9EtJyAzVxrErIRAIvdwlCPX5Oo0KyeE9UQ5H1wNHYe/0HU
	 kjqhgeUcglAk7SvSpbc5dwqU1IvTWKdrYwUVq0p4PzW8STEOPVhDpONZST4ao4Qv6MQYH
	 zpssh0KqCdhIOXlFe1GEaWbmL4zmQFCz/C4AkOQpc8IbmPYqik8xNLIMhvetAiSnu6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKnRo27c;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC934606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC934606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKnRo27c
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-35159e0092aso1409396eec.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229058; x=1796833858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
        b=UKnRo27chZUZO3OiQ22+j/oPEFDy6fGO5RwZb5gsOkEYbWw9X33TJh4SVfwGV5VYKm
         MH0UKnKObQCg76Gu2aouaPyDtFDG6KQm7ucRMJPpJICrH5Narw+gLD094j+JZFH6qPTJ
         J6rl0mpzLAWAvPCVbXOtya35913jwITegBYNIAb+qvE1dxgA/wkvZj8r0wOX5QCLEZIm
         +TQkuAlgZMq6wmTo5R6Z/b1I9XnaHNiSOgPNb7qaxcU+WSD+3LY35mBNsk3nzBnEFgYl
         HCrJTa0wyEDQ0y84QGEbQx812YMzdPsuPSc8enFr2kS+gpAmb91Snadzu/PWg3LQGqja
         mjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229058; x=1796833858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
        b=NadnG+HR4ehZU6oD/bvR83GNQkd9aFiQdJph75kDG/La7Bnhu8+CDUN2HG1Vqsk1oy
         JDn3E94r8Z6J5scmNaQdlCy9jGOd9EpssMLavwm1rogeT6uoIx51Sxp2sKW31e6IO+Qz
         Vdk7UhJlMrLALG7EEyET9Yy013FTj93wx0WL0zlncQv6PAU3H7CTFTykXGfXX7CgGjqu
         1zG13idX2Mq1zX0A1RaZzchtxo8wRJ5Ac9SvL8iNlbZ7alDoN/ArQVcJSvrID9VZMe6q
         pUq2eYxcQK70lQ0Ky94ZkVmuxfOBgCi0LvbcNKYSR3aqASriMfPQgjKS0QdH+nUvdO9h
         B5qw==
X-Forwarded-Encrypted: i=1; AL+hErEmtKq6PWWuk98TBcGiSx4qxk/S0Uh4WfXRjcnsrVwUItDoPPNyKmPOuW+gx2y5XntUDXMHFc9gBWXIcNw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tu4QWZSI+qyonzVEQF2U0yHVKjNDz7lEV02pjBHQkWpyG3yTj
	r9hRJ+8+oS6v6pyhYH5tLARgIkFF9AioEd4I3jLYlJhKTgFilQx8UoM0
X-Gm-Gg: AZFdTZcCvUh3P82PTw8XL4cuRsPluks3IlsEh856eYWidHuL5W6qSbcJXBVQbrqhifB
	khm77sGRLmaqqyaMdDV5LtIjlbBdUSTTDikv7mV874JWe8HMj7gkYJ2oBK/KU2LLZcTRtPXDqth
	7FRXQfy4LYtzLa7SuaKIHXt6uEmN5bxrGS6neNz4hcSE8P4GSDo1w77WjKOfDQfLA50IYYGF7Hb
	D/7F+ZShdHyvTKnhbTh5Dg56VwVn0HYxOR4u/r1AvHOxiEaF7VdVpcJEV7xo9ROCneWOI8bOhoQ
	+q6zZ55WB1Pm3JMGMBTKE10YMUlc6l9UHKjps/RNnceziJ+bvxW/zd4Vsh7XSHdTDHqKe/q2e2y
	Fc8+AAnU88PvOatPDJLLZlDUT5UzRRekRJpGp7NCAJ1XOjdKUF9mdQZvSEbsVBDk3EA3r/waCJ3
	wMcfutugQ2pd97FMC937pOv87NKQmGcXQwD+3REpvZ+LQtG2PApBj+BG1u3vmnQOb62ALZmRX6A
	qhw7FQ3L+7UIwixz7t8lfRTeM40W7IXJb6gmsCsLjpxp9d6tm3VN8orqCWvGKrVVBHIzCKc4Kac
	C8aa/Yo0MeAWbry/W/kw8AG+lCqYPyZMJBTrv3n325iuoJpvLua5z18PK2/WCBtuNXWmracsRva
	4eJnaSMTadorigUSzKYJv+V0csizjDbFeg8lyOD6WFwqXvggc5PsLAoAnQSSlFnSJuqgrPg8IN7
	kO7WFBRug2tpoAk+K0XHH9XKqNzgN3EIeZxUh+hghRvmpXZyUJjxAn8yG3ouwXnyEMd0C1sviL7
	w==
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr57441250c88.0.1796229057623;
        Wed, 02 Dec 2026 08:30:57 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1401:f75f:3f:38d6:378a:6978])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm154641925c88.9.2026.12.02.08.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:30:56 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed,  2 Dec 2026 22:00:47 +0530
Message-ID: <20261202163047.54901-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
References: <20260923022511.24932-1-navonjohnlukose@gmail.com> <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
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

On Wed, Dec 2, 2026 at 4:32 PM Rafael J. Wysocki <rafael@kernel.org> wrote:
> Which means something like the attached patch (please test).

Thanks. I will test it on the same machine, with the SD reader unbound
and its root port in D3hot, and report back. It will take a few weeks,
as it goes into my next kernel build.

> No, it's not this one.   This commit is from March of 2009, before the
> introduction of runtime PM.

Right, sorry about that.

Navon
