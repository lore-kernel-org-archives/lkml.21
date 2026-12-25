Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167819;
	b=hog2Om3NeHh5tPUkg9ftSP/O02+LP2TkPjAFjSmO0ushMVI4GUIxqjEJ9k/ihRPjgi/r
	 QrzJmPE1U1DvqB3HqOyDa59uUOjEo+wESE97N1ogVmeVY0M7fiKMPhK7XsJ11oub630G+
	 1AT9iQLsXle0xDs75HItvbz+QdLdwm0M7FVuP4m8muntMWuJaBp/fIEveSoKQDWOZJgNC
	 vIHo32f+TiVDx/Dfu7xxPAmuC+qikSILzWbrIDWijPfwRA6h2CCjG8c8/fzjMG4ZSsTRA
	 4/r1gN7CeJWWr2ExRpqAAi65IxDTd9AcSLKfBqEqwaGhSgBcOWK1fu2tMyAZMZHS8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
	b=i/IQWZ3xg4eRMdQUwsOE57uE5weHBULCrz54t/Wt3mypJGc3e+IzY22sD2QFJrfaZA3l
	 WchR7+AYaKm/9cqLPXVF9wPxKHQ99rdpJQurY/8X9IRukBFsjGO3ZsZkAEsESi2btwCYS
	 5zrzBGbsD0zL0xLXAHVpbmIHEW0g6Gnhz1ZQeuDK3mdDhdBLdP3zR0D6PG4xf6Kk6UcIS
	 zAjLUsnO+lg0wa5HbIadTY/wOTWfGWYNr6aHrsylSbF3RP1K1thFSli0D470QQUtFS1Xh
	 LmLp9oRhM1IKcsSmpcjEH2VwMoIH237Pk4JiC7UxskV+tb6ke0cvzYO9wSwnJwDnckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLvzbMMI;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B40C606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B40C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLvzbMMI
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3268335c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167819; x=1798772619; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
        b=oLvzbMMIQN85VpsB6YHC5z6oeeFEWMH66ZIAZtcR4fS0OsaYnl1eZi+5pLx3/4AnNi
         NdAaCgR2FWKDF45LmKmnS0uZaCdL1vuaokWXzMGA9furUGXIeZD1nWR8swif6zBDkgIB
         0WM3/WkQGQBv+uw6bpYEGw8DLWhNXoUsmBsFHGMgPiGsuqmxoXWRurPvAqGY3y98FmRq
         KFus/uJGQMKSjTOUalQdfQORTiaWOuv3MHYpgwlrTK2C3/lTBdaiVZbKQNvN/4Fa18B7
         hi6mfIcdPY5PRoUdc1PdKVoK1JF0z/Ee/UI/0ddngL+XdoSnCwQbi63w4U4SvnVnrjGf
         UaBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167819; x=1798772619;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
        b=0Z4stoI3OuOKH2GnUHazYKZvK4+D1QOq4kWTf6S19dQp8WdxUelYWSClAGVAlO6Avy
         J1X67IEtrt7wj74C+n6xbzznLwzGygmnBi1V0Xj7pnO1aZnQ+XeQ7QfKsUzCSXNM9+Ru
         BfI6EGF7q0Dn6ytg2ithwl/quwszOVvQP1Dwsy3MN6hpfYUlnsKZB+dXvKNODiIIVHXP
         WNtHbI5mhUMRM5ggyubcwma2Zvt0wU6K2/56ceiUGw7ChDTl5g33jQd0B/Gx46VWH3ED
         c4H4cB0/F1miSeTM2iiZ7biynKB2c783CBlC6xfx47OIKu07yR7iNGUc1I1CVP30cA5f
         CgGQ==
X-Forwarded-Encrypted: i=1; AL+hErH0xySU7QuhGbP9ssJxbOxaQ0914uXcxhEdGOzkmLZWzb25aQDLvF4egrX5oC4nepa8ioZ5rvr0G9bOEwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMQ998xJOKOSitC/I0GVcpLW179hlWgCY+o0T6GGjKRzKmtLXL
	LggmamRAwwgEWVWe8bBvTFENKA1C+cwpto4j/XCQHtLSL/FY7Es/t4aB
X-Gm-Gg: AZFdTZdqjLu6Wyk3ewNxANLBYkBVwFe9Aw9P7hi1rvI8+wD74IBII03NU1FkqW24gP/
	tEscZ8s5yfqYfIlBxdFpFjy2sZIJT2U2JHs1y8H/bMEw5dnGwujsyn6JiS7vClsN/wI5oxUBAz/
	krvCVdUiQSOQ8mmsLfYf5LQFjS0lv4uTdNRyiMlue0hT9lCfFYLa2mYYLDHcwU0BvP8ZHx7Mnyo
	/+oWPWcRLE2VnOydCZM9znlTON8FKx6HY0zJSKdOiu0ByHe9qV4aVWwE1NXL2z0TWHWGKRp/dBV
	8DZU4j/+D5mZIppcPKm3Hxfm9EEvDj7mYlA4CXYZYAZEqkTh6790U6o//m4RHJAEuyflq9buklz
	4xbWZpDAWkTDL0OvkOz4YqtX72bpIZuTBXJrrX0uc0RPLBMhDr+At0RLcwhkRRCxacdzMVvhZ/a
	tNoJJJIPWCDUecItkMQupVcVC3h0dznSUxT4MrUp80fmBilKNAkYO8peiRaf3aPGCBDqXP+LZhr
	2VPPJU2C/qXwa9LBC97kf5ZmzaXIFphx5cb8/WkSWiCEj1yzxb0SDL2bQ8E9estN9//Q1fl4AAy
	UK0+uw81ZrAY+KQNP1+1aGyR5l1AscX7rc2dcAuwRI95zxi7GYNQb+GOQ8WRCSpJgBgNqiwxWUX
	dmHuPwZsvCWmZGjk=
X-Received: by 2002:a05:7023:a56:10b0:1c6:e976:ed8e with SMTP id a92af1059eb24-1c9b7132dd1mr9504149c88.13.1798167818549;
        Thu, 24 Dec 2026 19:03:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm44500362c88.2.2026.12.24.19.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:03:38 -0800 (PST)
Date: Thu, 24 Dec 2026 19:03:35 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: emcp@enser.io
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, Abel Vesa <abelvesa@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: input: syna,rmi4: Allow wakeup-source
Message-ID: <ay3dAJzdUfa4_BuZ@google.com>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:23AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> An RMI4 touch controller can wake a sleeping system: while its supplies
> stay on, the controller keeps sensing in its low-power mode and asserts
> the attention interrupt when the screen is touched. Whether that wakes
> the system depends on the board, which has to route the interrupt to a
> wakeup-capable input and be able to keep the supplies on.
> 
> Allow the common wakeup-source property to describe such boards.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>

Applied, thank you.

-- 
Dmitry
