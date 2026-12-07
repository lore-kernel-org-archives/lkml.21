Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673967;
	b=0HKwmL47BWzZCJ6mejFS3LOSitOIXLkzPD1waCmdAEF4FoXedzxn0CPGLGTOMNmCQktV
	 UDTIm86VEjEazehi8Kg6yvd+2lh4Zu0yqfkdnFw7hhRi7vY5WbBQ54IkaIFzTLmVNykXu
	 wln0aq7imT5eDTQzd32AGRBak1CJadATWvrGg+69DEEekdl67t6JxEjyszp5whXCthheQ
	 Me1CjyoX+UjWZW+gYQ4BdhLA3sYzQ2Q4zEBKStcaEFzNvNIjkPQGiA3B7XurS1p2BaqCy
	 X4oyHYaqqAFH9H4xC8S57gyQes/T2iaNi3uDyBotSaJU42oVVNz3Wx6g83zwYAMU6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ewTZju9aNdiSnZ305yW4vvMGYAwytRfWhoO+wMSFJlc=;
	b=4T0YFQCxxGsi2aVPAc4pbfrnfOrXB7EH8eooh5ZogyA+3+hSeNPY++Nn6jQPfplQ3xdg
	 kIWA3iiSJbG3JzgJcQlRBT7sInhG3ky/exh5a8jHQjWHEsNwUYCeZuOmNdR4mCgUT87+i
	 OeXRmVl14pYIY3ozei5vDOIsTbikKNOC5ddRBhlVCSOJmY/hy+aTpNips4FFasN6DKMe5
	 DjMvT2P5p1DtYVKQL+LVdRWf4kzHb2t5pEk/5T4HCY8neyx8iBOI7NJGNXPUlgepGxNOz
	 //KzaKX5u8kNSQWBwtexXX50+J3mho8YxFjS1HFERmEdT0zNVV1PvEiPd0BsmZWO2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ2OHJTZ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1882606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1882606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ2OHJTZ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1628357f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673965; x=1797278765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewTZju9aNdiSnZ305yW4vvMGYAwytRfWhoO+wMSFJlc=;
        b=bZ2OHJTZBP1rcR4AQSz4ITFyFw857Wg3S50ye/AQKMW/yhXF0/wuu4mVaSzHqS8cEQ
         r/YuntXGkIpqRK+Si9u37uqJhDVhF4palT8bCbcKa5apxE7MIkakrfmaJ6+3jvXR7to3
         lals2xG70r6xu9+/8g+OSHJlnyrNeK5Y/0ivw2Xsdipk5ke4NzY/vUNHarR/WxeWou9q
         FaMEgVVwUbU+UCRcq0SZUEUPbNoub8vl6Ayy+vtH3rXxsygykRcYdNLPAte9mEFBWHhs
         adP9CxByG5IWNXClJoBrmmb/nT5Z/JUQvaZUjNxzgJtC9x2vCta4FQSx4u6sX8YrGKig
         ufVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673965; x=1797278765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewTZju9aNdiSnZ305yW4vvMGYAwytRfWhoO+wMSFJlc=;
        b=Kdf7Myhm9xT6dLHM2bjRZlTWy6QJxU8k9v5hp4gH8HxiB/nUx6TfMvJanK9M4mB28z
         ZAU/Xl1HqPJ20xfHcqaFKhPOf+Ui3fiRKFF261VtaDtI0JFohpYZHp+xaVD58I3k2SLO
         pwnDyTG++nwTeach57SdxKxEmMh4F8qJa1h6otWNn+7psRxIeg/4CeH37rrxPCeYnwH/
         jBVva3EXChWivnZNJCfQd6mL0/eunl0uxXl9ygLOi7bjeNg+l9aWXSInDJxlKlJJNnS9
         KOkkm2k48CYvGdz9EtJzbcQstpVrO+lYTmT0mpltBK+tv2UIXODiH7Ei5AXngI/f2EP+
         T3iQ==
X-Forwarded-Encrypted: i=1; AL+hErE/Xac+eo4Ti5BiWfBJSNGdlOmb5giIEAKwF+V16mYnkiHApmNjCAYYoz7YS+WdVBAPRl5WrgZL8tzgqmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGevebnCkBqvZ1qbx4gwn32+vSBbxF8K6/UfPFzCiA4h+tt7uzb
	xYZmjHQsLl6bYhxvWW0z0Y9Dd6cSrxncwVp7Vmcts6nzN2NVLAtJO1QC
X-Gm-Gg: AZFdTZce+l76l826v1B2xsI+IQ3kxsdyP0Uc2O896XS5FSIjNLUyr6p8XDZOsolQ1Zy
	gjrl0UHAEP2c44rYVUqnr2cu2xT0EJb/kcyEu2CPSWM5w2E/UktdKbvnWsb39/M/tMo4QYznG7a
	+Q2zFzN/oLS+aqNrAk048S0twLM/tUNraGG43RHOKut04XF4Di5O2L5xFF4eEgfLKg/zFWhfTt1
	1y2/zkCSVKNtZZhrFsgNkq6wwibQno1Gse0pm15nHavjQ4UaKIsz7anRpAysClCJBmwKuWCPISR
	+sCskLRCv8zxMowntQvRP35z2jEtDT0JLbThsG4ELdobTIynmTVCeh/hQAwkw2EERUy1XFJS/4W
	AfJ/CsxOIxK7jqULC0D+AU+YZlsFsgBNSbcvPEns0909Unef18v3L8i5w4LfUxFGYClG0FK4Rh8
	MJfByzYQU6OPFF5yQ5XI7tTNBHsV7235JX2hCUFo24g/oAMm8L1DUDyZ4SNq2dkw+CR1nO7Dbeq
	Tr3BhocHlWkx5/ZW4aEfziYOpUlhbDsEehJfafqLTD+q5GI7I0hPjTUNb4p8cnUeoY5ZdGP7SVj
	P5nFi3Rc0Z7hojJtBJNb3E0Td2t7c3+SGwuG6gpAUQTkQF6ptPdVuh2UMvmxN8ZxNEvQUcqnEpX
	frldG0aPHitKiJ4+a+lA0rR0yVRYdmMHyhM5clKYw3oONbEHt3hm9WOD+SphD3g==
X-Received: by 2002:a05:6000:24c3:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4d1ead4fb98mr23048575f8f.47.1796673965076;
        Mon, 07 Dec 2026 12:06:05 -0800 (PST)
Received: from fre3dom.speedport.ip (p200300e37f1a44c2415b6173192772cc.dip0.t-ipconnect.de. [2003:e3:7f1a:44c2:415b:6173:1927:72cc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm25791592f8f.20.2026.12.07.12.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:06:04 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: ricardo.neri-calderon@linux.intel.com
Cc: darwi@linutronix.de,
	kprateek.nayak@amd.com,
	len.brown@intel.com,
	linux-kernel@vger.kernel.org,
	reinette.chatre@intel.com,
	ricardo.neri@intel.com,
	tony.luck@intel.com,
	x86@kernel.org,
	Javid Rzayev <rz.cavid@gmail.com>
Subject: Re: [PATCH v2 0/2] x86/cacheinfo: Make cache IDs unique on hybrid processors
Date: Mon,  7 Dec 2026 21:06:02 +0100
Message-ID: <20261207200602.5652-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-rneri-x86-cacheinfoid-bug-v2-0-a00d768927f2@linux.intel.com>
References: <20261202-rneri-x86-cacheinfoid-bug-v2-0-a00d768927f2@linux.intel.com>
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

Hi Ricardo,

I tested v2 on the same Arrow Lake-S Core Ultra 7 265, on top of
v7.4-rc6. Same results as v1: unique L1 IDs, and shared_cpu_list stays
correct after boot and after offlining/onlining cpu8 and cpu10.

For the series:

Tested-by: Javid Rzayev <rz.cavid@gmail.com>

Thanks,
Javid
