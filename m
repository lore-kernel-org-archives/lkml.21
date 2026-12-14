Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223561;
	b=yFWETjihnaisswHJzJnSSAItwzbtzE2IckS6cruhrGFY+nrOpiYw73K40Ig1fmILDVt8
	 IbhsGJ0pAnsdUTU0v8C0FI/eadf1NZ9t945DCcpfo09u++2N8vyUU8omkPNaqOzzGH06J
	 mJuEBpZBR72JX4wYY9CauAEe6v5oEVSGGazqnrsAJLPXNMPGNsgUYx5Tzgn4Wq1Noqvt7
	 rVyexX5xSaZKDO3D948zKfO4OSTbcuypzuyRG4aNOs9u13vbZtdyvEecnKaq8ddtk6l4S
	 6e6z+hF4KC7iBjrreijBueOM0T7sedbGNr7xh9Aytd1m7bTC1PdoMV2Xyl91dhMmM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
	b=1lNrzKwuALGpQjhLRDooB3843CuGBgrHLrd2pvO9xwApdAW7RbUa/YgCins1ihWqWiGQ
	 tyZFQ8PTFnBo9+8LlK6tw0JW3aFcIhOVsSzoeDjEUOp6vSsMX0a5/lqMQjchE4swWhEVG
	 C5fL/wC+EvhZ7zFaBynVxCkraRCeKInXBEEJcTIJbEJC9BcIsFyNrCw9rgCooy+bwuZOO
	 LSaiyL2+D5pm0L9wvJ9uJYnEIS0ejSTojNU1nkTgv/cZzTs8ugxjdZHHkbnZfXnO444SB
	 3nn7+oQYXMRaFe44kU8Rqn+Fff9M/lLJeQJ6GfYO8sFdr+/QJx1qKDlqs4NWDA7TCCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWBh+iTM;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3442C606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3442C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWBh+iTM
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1964428b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223560; x=1797828360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
        b=yWBh+iTMtBmU6qtFrrK7DyAgS6rRHRBRepvAjDjyO/cUHnb31jojS5shjKCRQec99F
         Nm1Y0VxeXOHPZLJbrVKWwavwL1NeyH12wu6C0KkDChuuchprPmu/Rw+s0e0cnN99jsIt
         8BNApBNKjYs3WS5hnAPg0zgarBFh4mDfMBi7lPlz2EwKP90bSd/ns8NeQrQf1sxnrDUR
         uy3K54outf2uu2qKdphhwr4zZlIsXitIN1NZhWqXBofkd0Md4hyHrCdh8gS7s1ejgvq+
         D84xsMmAAY2+/rpTYwCV7fI4mFnTaUANfrpiTIVp5mNtDnKb9caqAm+HLTv+BwUhtFjT
         XkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223560; x=1797828360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
        b=rVVXT2U0A/7HcMxNQabZO5uipZwiyIMR+nTvisWiuShEqT8/m/htn7CLUE7RlB9uFR
         C0L5EV9jLpdMUS9pPyArw9WHF5eE5yGTFNax1YvjpKr+l79b2bhsQxzKeUTgBsu307Kl
         pTqCRnMxFyPjiwxi9EwLTgzykOrctFat454OLeAw+O9XvOyjo1HmzCVw0N7rZpiTI3cM
         5CvcehFgMstcyQCieu0VNWlBfk6tsTnqU9dFlvbGb+UNvDQbY+jG5MaVZs6JtrnrES8B
         bfo+Wt0AZD8H2lr7d6CLUkZYCXksmAGjDXRPj/RgWxJaNvtF/aw0wy/EAJfvQA8nhLO4
         3MWw==
X-Forwarded-Encrypted: i=1; AL+hErGaktldbBRhU58a/s6ejyASUsnclAXDoQbTWhMrRBG1AzlYdG9qxS4I+JOHKwag1Uf/mRUO2NODfBrRwc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXFHL8RVpBPTYq3Y/B49AwKjNjZrljWos3PMoMCKtUW8QqQy6t
	q5hoOyOp6mi8maet/G24MBMjJOLA9rsH2dXB0SXLgtsZVBMuZLY5oReM
X-Gm-Gg: AZFdTZdkTn7ydajhjpT9fd/OLVT2IthPnofGM+43eugFpP6vl3UkQkx/fjznlfPhoF0
	y2IHEBTiQnolHn3O+8KRAAJHaNDJeINQbtmMQOlcY/yrc8OxLMN01Dd4BuhZjOzC7S33Zhk6oeQ
	x+3wsCqGMwKzh4lA2aeZmHwQ4uFwNSUQegikoGDBrnJvqK+6/QQ4EUQDuLsQ0td7muzWF+hMe3a
	Ymx0dHm9awwNarsbYHIPxuNJqJs9ErpA2t/asirylGo2Y52MesVZhIaMyeCJtiwfkRtV4j5Tvzn
	IGRFwcRbFW5y1P9v1oBJWRCvLJWqfK1AR2JAV87ciynyQoIfz6JfxobipDjFrZKLYKx+/UjyTXt
	m9lcqM2w3ya5+U+qV2yjhQfvoVdlnmAZD34xvo9lezcbWgm4ISDEJ/6IX5zWRiA/BzlRGsuMzCv
	KSxZccRAywssY0SfDD4hs+WyOBb7RlGMaidT0kwxG0WeAvd36jUyM4XbBQYNduOx6FDcj0n5Kjd
	Sa1ntuToLEsi6RhdQjVCp+/HtBeDETgUF2WmLoVam9OyXJRxWCGRfCWsirZYe5Zgqtc1yaZilVn
	eT1EOi3Vsje0KdVx+mV1MT91p+nRGkzSUzZHGji0VZSIHOQRb5BLMOXiXp9dBD789a66cUPVZKN
	tDTQN/OkXMfk6G5O8Kg==
X-Received: by 2002:a05:6a00:1885:b0:8e2:5619:fda3 with SMTP id d2e1a72fcca58-8e9ea5d81a3mr3696657b3a.26.1797223560474;
        Sun, 13 Dec 2026 20:46:00 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e53dsm2372190b3a.28.2026.12.13.20.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:45:59 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Gabriele <rocchiagabriele@proton.me>,
	Aditya Dash <mradityadash@gmail.com>,
	Antheas Kapenekakis <lkml@antheas.dev>
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Mon, 14 Dec 2026 10:15:40 +0530
Message-ID: <20261214044540.215275-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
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

Hi Rong,

I'm working on read-only custom fan curve support for Legion/LOQ
machines. Your series overlaps with it, so I'd like your input before
sending mine.

My series is based on review-ilpo-next (98cb5733b225). It adds
lenovo-wmi-fan, bound to the Fan Method GUID
92549549-4BDE-4F06-AC04-CE8BF898DBAA. It only reads the curve:
temperatures from Fan Table Data (87FB2A6D-D802-48E7-9208-4576C5F5C8D8),
fan levels from Fan Method method 5 (Fan_Get_Table), and the active
thermal mode from GameZone method 55.

The series modifies wmi-capdata.[ch], wmi-gamezone.c, wmi-helpers.[ch],
lenovo-wmi-gamezone.rst and lenovo-wmi-other.rst, and adds wmi-fan.c
and lenovo-wmi-fan.rst, along with the build and maintainer files. It
doesn't touch wmi-other.c.

The overlap is with your patch 6/6. My driver exposes read-only
pwm1_auto_point*_pwm and tempN_auto_point*_temp on its own hwmon
device, while yours exposes pwm1 and pwm1_enable for the same fan
through lenovo_wmi_other.

This causes three issues: the curve points and their PWM controls end
up on different hwmon devices; your PWM scale (0-255 mapped to
fanX_min..fanX_max from Fan Test Data) isn't available to my driver
because Fan Test Data belongs to lenovo-wmi-other's aggregate, giving
the same fan two PWM scales; and in your manual mode, the curve is
inactive but a separate driver can't see that state.

Derek suggested putting curve support in lenovo-wmi-other:
https://lore.kernel.org/all/CAFqHKT=ozs1i1GwTwhh_A3DQauvn78cL8GHvJJGz+arRsZ=1Vg@mail.gmail.com/

I chose a separate driver because the Other Mode dumps I checked
expose no Fan_Get_Table method (newer ones handle at most 17, 18, 19
and 99; on older ones, id 5 is a different function). So something
needs to bind the Fan Method device either way. Antheas also suggested
a standalone driver:
https://lore.kernel.org/all/CAGwozwFNanrMj4TG1LuxQmRzVXfqc-3Veridf_Xy73DeOO8k8g@mail.gmail.com/

I see two options:

(a) Keep lenovo-wmi-fan standalone, with its own hwmon device and no
    pwm1_enable.

(b) Expose the curve as auto points on your lenovo_wmi_other pwm1.
    lenovo-wmi-fan would read method 5 and pass the levels to your
    driver through a notifier (like the thermal-mode path) or a
    component. Fan Table Data would join your aggregate too.

I'm fine with either. If you prefer (b), should I wait for your series
to land and base mine on it?

The work builds on Aditya's RFC:
https://lore.kernel.org/all/20260821214728.87773-1-mradityadash@gmail.com/

Aditya's family survey:
https://lore.kernel.org/all/53842308-7AA5-4885-94D9-527F6140CA6C@gmail.com/

Rodrigo's method 6 capture on a LOQ 15IAX9:
https://lore.kernel.org/all/DS0PR18MB5477DEB7537E814909B41586DBB22@DS0PR18MB5477.namprd18.prod.outlook.com/

Your RFC reviews:
https://lore.kernel.org/all/f0a05df88c4e0ea2f9b7680b24a94c227e5375e1.camel@rong.moe/
https://lore.kernel.org/all/3dca1e1efa285d8644b8ac681a5fb41742ce06a6.camel@rong.moe/

Vladyslav's series:
https://lore.kernel.org/all/20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com/

Thanks,
Punnay
