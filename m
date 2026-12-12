Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071466;
	b=Woa+CCD4dOJvIhaW/6aZuKEH+/+iNwQt1v1mBKgFYtA8aZNFsO8R4rFr8LHaVG6MSqkX
	 j8wLfjUyGxcCgB3/GrFRlHhX06HD/xuw54AEQ+xOSzhPukglETGWMhvLIIFkMFIFsHcVu
	 cR0K++/7lKJ/gbCQVHFI5wgRUX4RlL+0/NSGVNOZ5um2CAWQ+10W75hhUDytPpP8Pbmbx
	 q20grEiGknYO+1bdu/awIbujKyvJoDzeogilmgJ6Sgmd7c+BdUuLy4gccYN21UrVcAThZ
	 IhvATF1fvVoje2Jejfa1IHN8ndILFoi6/9+hnFkwVcjEyMU36zR28bgehpAcYM0N5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
	b=MutX60hztg9Cz3igdLit1K3kEr+6YiSbov7B8KEX6YkAJ9E/yCk7Aby0HxOKh/6SckWo
	 AF6lgH5U/cv5btDpSz1+Vne5sl0BKofpsZiPBcmh+Sx9nGVkkAj4OnkoqN0EEOAK3dUg1
	 ACW7W4L8VAdtV/7lOJQec7bupJ/wmGBcNV//cHAu6TBqxSL4/lGbGF5e14RWL0JkBxY0+
	 MEuE5h67Kr8PVyeD63Q2yGIPLVsOjqqFqKmB5Iu5QNuKSbVNV8NthpQbLTmbZlNwNMNIS
	 KYgdDYtqfCBA+wctL4pC4+WGybJBXFMaUTbLPI82k/DdohXvT2+Q0iXXdDYhVNFQlyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF9360A2629
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF9360A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so16866985e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071465; x=1797676265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=M1jQH6fyszg1N4FVMsk8PbCyAP9b5sMJqWqcc3ZmvFTCgahDVgVyzbud0JpSEKOUI/
         NOSxXIFiPt3pio0CIFn6nB6RsmuRJUt1cZgrewtmhy+4Ow+tr51m1Zcmjj1BNCrvxjK3
         oJ/yUiqbyjtKh9VOY/QiKBmwE10RV652Dm3LmknIjNC/1AZmicQqiQVdyFs9pljiDRR6
         83mEXLtTCtYTcUh/ezMsz+GsIa9Qv1uN5WvwP4vqAsOb3Z8J1V21Gn1STDR4e6uDuQsU
         c2cNbWBScolLR48GLJGXFp2LNIlBLIEQ0K6UmkI7jUidqv1cD3qwJRMqVgO/IXVF45Mf
         KrPA==
X-Forwarded-Encrypted: i=1; AL+hErEfst22wKOyrZ3FFEPmIRRQG0mP0YS1L8mdkv8Wlm5U5vUiII0W1MDLUtyGSGoN1+kmneBsUTaGdNhX55A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H5iaUEX9sV9AFBUVYLxxXqbKtjTumIb96Gz2nRM1A5AseciPd
	FW51R/qpva/Mu7KAXr7G25f+8vwUeYr0iUl95UJNj6QEYCghfgXEPLN+
X-Gm-Gg: AZFdTZcBLN8Yz0f75ssK1dVAL7nNNgukm1xlUFO+WkhRIT1vE1ucF5lQYXPHHDN0c/l
	yFZUYvEFWXrXXAZWECGL+ZMH5nuab6ctvZ0C0XPC8wmQvS+ZegNbax32/1a8Cfn3BQ+SDwkbV4i
	k77FdBERrvl8SFVoM+825uJ0YAzHi0D7E+Z6QaF1gF4r7lYrTcSAYwcYNKw6/gTOfFeLbbPABBr
	q6LiVLJUWKhvXyu6i85SNpXzxJOnYF3qRfFqaoCVZlmi7ojAE+6aAWnRBulinN+9+5g4yrKj6XB
	NWvvpcbEv3Cauy1ImQ8VaYjEUk61iWLtoN2sB/fP0Q78oSbcGixDz8yuCQ3AXu5UTHrr7zaen+M
	sfJhxa+bXOASXPjmcffeCLEQwiYOp/A5fyL5OJHPrRIoN3+Lv7ITfL4feFw0Kj8gNwUerWj0GZp
	fAs8PBsgdd/iI3ZW8ELzWli+rLyRbq3GZvC4kgk2VRAV6M160gB+z2y3qpFrw7O29XrwyQwvNDU
	8v4uouVvS/dOTfzwfJJR6r+aCHNzdf7HaW/4u15A+KkJajgGvS7ljziLFgmFxYfqBc7sIvrVH11
	SxTeFh13VbbyCX8yhi3e3JioZMHoK6l5pE0eSRGA5g67Vxwdemk6TbGNdp58DW4KvPqsO47D3MH
	23h/oKNcSo6y5PIXAQlNdonqI
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr15178765e9.1.1797071464954;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sat, 12 Dec 2026 10:30:52 +0000
Message-ID: <20261212103055.170862-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

