Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993096;
	b=L5zOtpgL549of/DGNWpx9P/NRQ7ZMShqiGUb46bkyRRTxN5csZTbTY2NXeADFYGzfikC
	 Hm0tfeZ5wdKQN7XEFyKOWSx0JTo4KyJ+aSYD+tmmxtjoqop4fKCxQk7WZ6RzlwB/D6Cuc
	 wLFpFSeTMfmdHlKwxyCxAEPIzbpY93mKY3rYEBGvEsP3gicJeHSKBBcsPMX/o8umxZni5
	 fLNQF365KRDWNi8QzdU0fZGfLhdeYSOTC9JO3pRhycIhTSbY4HyxzTnUrlmVYq04M7fzI
	 GJZdIXUqt4KJI8706cAeVI9LomT7YgeYRZxpESpSlDvXKT+yYmEyhey+peGEk94mQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zKYo9pcM0ab2JlQq1nfOHu0zRIk3+YwxOdksV72V+18=;
	b=ZLDM1IDfkaUGTdEcagiKOCWRF9x+aSNRqFyrWLQej9GyAT0xyNciQ1pG3LJ1tQZZ7Cjp
	 ikShI7nhn181yE7LJGbQhhMLNbDyjiogd5aEz6G0auEQkOyVfX6PvfT6njfcZypupYGEs
	 DMVZ6nbljinzqwpGEC+xB6NhFr0oWkFg0guyvcc3tGIYrJgBe2VtcJqYBz/PqB5gnpxS+
	 I4hz0WqrZOsUWvpHv76WLVr7fja1srTc1xDx+PU6Bg1ax2/jXgccxlbYJ0gjj7gPOKGeH
	 Z3iC+1Dp8e+fY7NUpkdDXssQnbI+pfS1sg6xbNUhjTwYrcS46GCnRA1MExGTfmSrYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6klSrev;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB04606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6klSrev
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so208026a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993095; x=1797597895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zKYo9pcM0ab2JlQq1nfOHu0zRIk3+YwxOdksV72V+18=;
        b=c6klSrevqSnSMnzRuXSzekET8qq7LFRd2W2iSJewu9RvGLevyW0Mid1PhjrlOOSNk/
         dNhejLKlAK4BQbJaog9Q4wKleZtlgqw/hbfuU+6J85VFJboOi2keoIirsLgQAMoGL44C
         V0FTcnRCjDKGN533riLTRsqParcdpaiAJTp+RzFEqFuy/XK9k2MjU+m3OPln6CcHA4Sy
         yJ106VKUnN+t5hOxTTZ5yrcyiQIwRHX7b+zqo+jfbK+aPzfyGSKd/a/eENdwYkDp+2i9
         BCuZrh1Xp1Z0Z6m3+//PwsMqudIGbiOqx/HYd8bDeN/FNke4856KHzCQJA+LU9hP4Orc
         kucA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993095; x=1797597895;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zKYo9pcM0ab2JlQq1nfOHu0zRIk3+YwxOdksV72V+18=;
        b=QySOaYpKkpHreRhTffqMQLXlHOaXJ86g0BrzWh8vl0i5T9Ffk486vVPgo98XVta+Wz
         LSHyHqkOQEHjW2kNw8Q7zN1vi7LjX27tEESfrAp5Q6ZQFeC8AOXIfifPH1nh8W2eeOXL
         ejar2A/pfij8E2oHfVW6HPoKyKajZ++iOOGvVFbqr5d/n2TIl01wWpXfq+dcDXGT6Frt
         DMzMK1UsYAlkgH9tEJ30/m1q94ek+JhDutm6YGFgXOPzRHQqlVqZMJu8MWSDAq3iHA9+
         lYh/5q1WuDXWFDifCv/wlaWFOzwMGfXim5ULJrA5NAuSRjFxYoswebGXP+SxgXnE+MLM
         SLew==
X-Forwarded-Encrypted: i=1; AL+hErGwH+3daEQmeM/7zrmRFySeC1B/paw6ILm+Khd4tQ9jIe+Mz6mUNO9IXOZR5aRtJxDiz83vZn7ZTnRve00=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBy9vRwUQo/uoZhTAVEqLvoKVvooFDyK02XBUbJDJSBU7FKYFj
	+ldXVQO5LDlv3t9uSw7XsBFmELxHgFMIubGaP2Ghtv+uy+ZXDxV/e9LR
X-Gm-Gg: AZFdTZdlGkaK/PP4lWMa1TBNptHrL+TfS6u2ykUx+Rr/caV1Mzxwcy53RWMcoJTHyG8
	FVvwebz8mazlMMh3VrngpAO3OOlIGo8kSNaGZXnMN2D5I5ee2mS3OPVNYReaY+sr2V10xhfqRb8
	4zo2JsfTWuyA8W7cWx0XPBzR+8u6JAvrzBCKOTS2waPkOzjv4/K5DnZGIOatFQbLcYr518yDqa/
	OEkw+sEh162D4I2N9Ftgm1I4avRmrwUSqH6eJWlimOLExiDln4cQ7kePvDpzEEFIjYSFqWUYpIW
	iGobvF1Dk0fhBBkyDWIflAU8APh8hGEv8RfgrItvk4Cdc6goyVMcuzQwkr25RMY0W4yc0o0Fryp
	1NEXLXhydhfYtvI+I+IUpivAcZ2L75+olfJR88gof/mpq59c3bU3tkDcc2ThSKxbWM1S+UXwRe7
	nghpiM7+yImooFblko0/rsp8VWdk+Lp1iplEFM1U1kUuXOHw3grOda79abCEThB1jSo5bI00jp+
	4jiOgIVTXK6ZACViQ4wOQEe1xbQsWJzg3gpArQqqpZwtkk99hwSOG6tGvAX7Eyj+S6atz3asWW8
	1qzbBxBuS5/LZrNeWLfsTBzj2eWTNHYihio14j6PDV84gXOizH27DN4wdl1iQiM=
X-Received: by 2002:a05:6a00:244d:b0:8e0:5b4b:309c with SMTP id d2e1a72fcca58-8e7c8193599mr2911376b3a.44.1796993094932;
        Fri, 11 Dec 2026 04:44:54 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:beff:ed7c:4321:bbcf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2841de2sm1703938b3a.50.2026.12.11.04.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:44:54 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>
Cc: Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: Re: [PATCH v3] docs/zh_CN: Add core-api/irq managed_irq Chinese translation
Date: Fri, 11 Dec 2026 12:44:39 +0000
Message-ID: <20261211124439.3004704-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128091723.983803-1-w1355457260@gmail.com>
References: <20261120160539.103773-1-w1355457260@gmail.com> <20261128091723.983803-1-w1355457260@gmail.com>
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

Hi Alex and Yanteng,

A friendly ping on this v3.  It has Dongliang's Reviewed-by and is
listed in the Dec 2026 #01 What's cooking summary.  Is there anything
else you would like changed, or should I expect it to be queued for
docs-next?

Thanks,
Zixin
