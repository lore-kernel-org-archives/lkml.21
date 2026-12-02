Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179388;
	b=o1vAeCsPTHb1YeLMr6cnDiex89h70Ol7gcfuWoM2ggsRzR9fZZJKTDYiLR1NJhaU/vmM
	 1IzkewtnpBCAdUBSJtbCRBXPR435E/ZRXlMbNTHFNU/CYbEb0LEYKLFub6TeAGX1YuaU6
	 1dge/got1KAw0mtndjibkhg2QQ0EA/qoiDvS2dcmkTbU5O/HeFOoFJqIUge1tIvmF+DTJ
	 JXzzBa2lbWboircT3ZRvLeYWmmE3rCrcK8zOdJhtRfQ+SBxywmRsygvO/RSHbwEp3S3Pa
	 8wJUYtL6a7Bp8PQnpdsxpjwUQdTXAIlzffLq9OdNNZhf1OwIOxZBeXNGdbIaLjgvEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s5D2Fhcp1cwGVqmjs3lLFJp99hBIRKSK3B+6M2Wc1To=;
	b=MR/WOpod1BPYd9qguLr17bEQ5sHvTF62Q4MjKsd4ZIIcHrK72pbrtF3i9zZtRUhFnJgY
	 5MaqR8lp91U7QhS77n89Rcket2u18KEQkAyZa4ycRSGpqztJhaG46lqMYogzNUe3hguME
	 EDkWvbcNnUCWmiRWcWQLGYZPa+zWyMArWJh5jNfmSIXoo9F4mw1bzgs+2S3yBV5RjVYJT
	 KRw3uHSOlp0yAju6//1BPx4dJbdLK29+RfX7LePfkGnvtRKpQw9IzNKHdJ6+hAoAjOHPG
	 3lXnZgO8Z68wIKle1Nej/O/3Em1Vtk2JmEAqwLIDXkDll/E28R2hZktlzcVamQdqZ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T95gCYKu;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DF5606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DF5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T95gCYKu
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so23376304eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796179386; x=1796784186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5D2Fhcp1cwGVqmjs3lLFJp99hBIRKSK3B+6M2Wc1To=;
        b=T95gCYKuIkj3NJsF2jddwVD9VvZqZZAR/aBy2XRKHnY/QrjKGjJegbTyiaUCatpTXC
         iI+29rzc+fE9pWI+lEzh1uD9UeHMfrNjI5whd+TpcY2JKpsyB7fDSQn/mtyTy1ho24Hi
         rZpv5pHhNniw0yaMr35wUdDPIWSeHUvXR02dyUnG2W4GHeFyezX24kfZPfkzLfPBX4w9
         mafpkysStnYXUTtFF6kehwZqJauzYWOMsDvQLhNuX4zIzWgVf4OKJ9Fv6VNTkz2C+Sud
         VoA812GlsQvPRkO2NlcDbAXCQvN4rNqzJEOqpGohJGhBfh7/23amNpxWoYCqfr3E5RCI
         aoOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179386; x=1796784186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5D2Fhcp1cwGVqmjs3lLFJp99hBIRKSK3B+6M2Wc1To=;
        b=wCfeuAqJSavtEVTvHK3nUYuqAuB9r+CbXkdaDsT0ZK46aMTUXKuQOR63Vc5K1hHM+Z
         /qxepfc1f8rZIucU3SWIZ5BhhcGIuV20kChb+RHTUHJlX+VCpv/NxDfNsDzRtZTn292J
         +q8GU+Ej71RCXuDJhoY8KJNLrQl6d5bpD69peZuj3XoxmsNMI8dsakQMibaSMw7aY90L
         K1AWJhJ2+Csqi+EHVC9wYUErKmcVRa8wOarhqHqwcfaaBJmu8h+hGiTEO+mT5BO3TsxC
         cePjN59YbDOwB0AK8RVdHhoVoUxVYm4Tu4NAf6O9HNbr1K5pfmtmZLrZ35DF60wDty1O
         swFA==
X-Forwarded-Encrypted: i=1; AL+hErH4spLXcS8MR59uC7c7p5wcS8u8IiautOU3ky9Pfe3Hroc0a1ruqr/ZcK/wtvkM04Y/1TB/G13A5ia90VQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aeeJfs3Rk6MBgHpH51jSDx73AtYJh5YpM1XVDh5Xw6XA7Y5Kt
	sZP8HIF1WsZjT7zT6EL56RWgaRaRw4mXppRZeiNj6Ylk2Sytheb6AmUtjM08dtWEag==
X-Gm-Gg: AZFdTZcaMMv6Iu1MuldaymQU88sP+xQbLTv0wvBVMh7SR45t1C6DxQihGxH1yWmK7H9
	SN45soFcNxZrQhJl6m0YNLbU9THVFkWCgPJRV2VUOR7CnfMO6ZbYHsL2IgU+syfX+Oa4lX8DMvI
	0gjnuWk3RTMjKQeZL/1hABKKNeAnaJcT2BUo5tWkacyk2AJkDjZbEQKxszhBM/9l/y/OVzHEBlr
	x0jJijQChggOXIHDj+fb158/FGTiFVSgWkQ1Q8d4Vfy6Pz6Z5RjRcWTQ5i7a5yk2Q/M35hZhL0H
	W2MD9M2R9fofApU7S52EotPI/cS43O9MWfOuF8EUgeJzufW/z6EK7LH1s18hRFNfBm6f+BPY3ik
	HtsSiyMWJVvFyNdZcL4sx1uRqcHhRq4QlGnPnwpZHxNmtrhHf80Ua2YrfQmFogqtA3oWOe6RNNP
	h8YeBwSXLyr1K39Q3GZxHhxTjuHFNicv5QineupEzmf0dI9W/A0ltGqVX9WZV05kiRIfENriNoQ
	CZltTswZaaW//qx9SRxmzT+8xRMCgyMyNVicVhC1PpwpagNA1zDsXaBLzGrIs+EnQvH6ME1I+TQ
	LpAbQDL/5Mx8z5d1ZBIpK2tgQ/k7vNk+kvwE+yZjpXcZIYFhsjvRwf9VWDkJL5LQ89OL4QeEu2c
	BohaIMj4peqJ4ev73Jg==
X-Received: by 2002:a05:693c:69c7:b0:386:b745:ac60 with SMTP id 5a478bee46e88-386b745b019mr25562495eec.18.1796179386419;
        Tue, 01 Dec 2026 18:43:06 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100925531eec.8.2026.12.01.18.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:05 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Rahul Sharma <r-sharma3@ti.com>,
	Robert Nelson <robertcnelson@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v3 0/3] net: ethernet: ti: am65-cpts: add PTP_SYS_OFFSET_PRECISE support
Date: Wed,  2 Dec 2026 09:42:55 +0700
Message-ID: <cover.1796179313.git.jjc@jclark.com>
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

This series adds PTP_SYS_OFFSET_PRECISE to the CPTS driver for TI K3
SoCs. This brings a similar hardware-supported level of precision to the
transfer of time from the PHC to the system clock as already exists for
the transfer of time into the PHC, whether over the network using
hardware timestamping of packets, or from a GNSS receiver using hardware
timestamping of its PPS signal.

The system counter of these SoCs, the Global Timebase Counter (GTC), can
export one of its bits on a push event output. The Time Sync Router can
route that output to a CPTS hardware timestamp input. The CPTS then
timestamps edges that fall at known counter values, so each timestamp
gives an exact pair of PHC time and system counter value. This is
similar to the PCIe PTM integration on these SoCs, where a selected bit
of the PTM timer drives a push input of the PCIe CPTS.

Patch 1 adds a ti,gtc-push property to the CPTS binding, which names
the syscon for the GTC register frame that selects the bit [2] and the
CPTS input. Patch 2 makes the driver wait after each pop from the CPTS
event FIFO, as the TRM requires; patch 3 relies on this. Patch 3
implements getcrosststamp.

The series does not set up the Time Sync Router. Mainline has no binding
for it on the J722S, so for now a board overlay sets the route, as it
does for ti,pps. With Rahul Sharma's proposed binding for the router
[1], the CPTS node could select the route itself. ti,gtc-push would stay
the same.

Tested on a BeagleY-AI (AM67A / J722S), a BeagleBone AI-64 (TDA4VM /
J721E) and a BeaglePlay (AM625).

With this series, phc2sys steering the system clock from a free-running
PHC sees an offset that never varies by more than 1ns, whether idle or
under memory load. Since the PHC and the system counter run from the
same oscillator, this is the noise of PTP_SYS_OFFSET_PRECISE itself.
Without this series, phc2sys falls back to PTP_SYS_OFFSET_EXTENDED and
the offset has a standard deviation of 2.5 to 10ns when idle and 22 to
31ns under load, with excursions of up to 200ns.

When the PHC is disciplined (by ptp4l or ts2phc, to within 4 to 7ns rms
of its reference), the offset seen by phc2sys with this series has a
standard deviation of 2 to 5ns, whether idle or under memory load.
Without this series, it has a standard deviation of 5 to 12ns when idle
and 22 to 29ns under load, again with excursions of up to 200ns.

PTP_SYS_OFFSET_PRECISE has a fixed bias, the capture delay of the push
event through the Time Sync Router and the CPTS input (about 11ns, plus
an undocumented delay in the GTC), which did not measurably change under
any load or CPU clock. This series does not correct for this bias. The
driver similarly does not correct for timestamping delay on extts
inputs, nor for ingress/egress latency in hardware timestamping of
packets. It turns out that the bias in PTP_SYS_OFFSET_PRECISE and the
delay in extts timestamping largely cancel each other out. The offset of
PTP_SYS_OFFSET_EXTENDED relative to PTP_SYS_OFFSET_PRECISE is about
-50ns when idle, and moves by up to 40ns with memory load and by up to
60ns with CPU clock frequency.

The implementation was also stress tested by using ntpperf to load the
CPTS (-D 0 -M at 15,000/s and -N 0 at 5,000/s). No errors or wrong pairs
were seen.

To try it on a BeagleY-AI, apply this overlay:

	// SPDX-License-Identifier: GPL-2.0-only OR MIT
	/dts-v1/;
	/plugin/;

	&{/} {
		#address-cells = <2>;
		#size-cells = <2>;

		wkup_gtc: syscon@a80000 {
			compatible = "ti,am654-gtc", "syscon";
			reg = <0x0 0xa80000 0x0 0x400>;
		};
	};

	&cbass_main {
		#address-cells = <2>;
		#size-cells = <2>;

		timesync_router: pinctrl@a40000 {
			compatible = "pinctrl-single";
			reg = <0x0 0xa40000 0x0 0x400>;
			#pinctrl-cells = <1>;
			pinctrl-single,register-width = <32>;
			pinctrl-single,function-mask = <0x000107ff>;
			pinctrl-names = "default";
			pinctrl-0 = <&gtc_push_route>;

			gtc_push_route: gtc-push-route {
				/* input 11 (GTC push event) -> output 14 (CPTS HW5_TS_PUSH) */
				pinctrl-single,pins = <0x3c 0x1000b>;
			};
		};
	};

	&{/bus@f0000/ethernet@8000000/cpts@3d000} {
		ti,gtc-push = <&wkup_gtc 4>;
	};

I used an LLM coding assistant to help prepare this series.

Changes in v3:
- Patch 1: added Rob Herring's Reviewed-by
- New patch 2: wait after each event FIFO pop, as the TRM requires
  (Sashiko, Simon Horman)
- Patch 3: dropped the arm path's own wait, now done by patch 2;
  corrected the comment on draining the FIFO (Sashiko)
- Rebased on net-next
- Link to v2: https://lore.kernel.org/all/cover.1795143925.git.jjc@jclark.com/

Changes in v2:
- Rebased on net-next
- Dropped the syscon compatible patch, applied to mfd by Lee Jones
- Made a failed ti,gtc-push lookup a warning; the probe continues
  without PTP_SYS_OFFSET_PRECISE (Rob Herring)
- Three smaller fixes to the driver, listed in patch 2
- Link to v1: https://lore.kernel.org/all/cover.1794284248.git.jjc@jclark.com/

[1] https://lore.kernel.org/all/20260828100615.1700223-1-r-sharma3@ti.com/
[2] https://lore.kernel.org/all/179511436097.97786.7515300839199702588.b4-ty@b4/

James Clark (3):
  dt-bindings: net: ti,k3-am654-cpts: add ti,gtc-push
  net: ethernet: ti: am65-cpts: wait after each event FIFO pop
  net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE

 .../bindings/net/ti,k3-am654-cpts.yaml        |  17 +
 drivers/net/ethernet/ti/am65-cpts.c           | 313 ++++++++++++++++++
 2 files changed, 330 insertions(+)


base-commit: d7f7fac1c3220a430559c6d43904e27917ae1eb0
-- 
2.56.1

