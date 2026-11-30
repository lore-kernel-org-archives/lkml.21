Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056244;
	b=BH9arBITQwUp96fiyqfrbEddWgbgQUPZFGzeVh7OPNLx7z/hUGJIdzBn1y1URzsq1vOU
	 0fmxxDyQyGT1Uze4tuqKPbtS+vsE4TQryTxCqO/Vud78h3CLnUSux/B4SfEc5qSlbbrat
	 6nJI3jwlDvztSDHe8U65u5S6XQU9lCSxUi9CkFiAI0k87RnZ5b2GdhmfrK9xpm+RSlJeq
	 9Fq40j+3ruGeztl91qwcqoS12W15erSXK2RmlM2wjgEBC5wpa7m7TgxYu26Nfa8kIr9dN
	 xpZK7/722fVBQBIxRE8WZSFBIu+QKzgqE/90+n6E9pz+Zax/iKWhUPNveVxXl5hCniw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7ypcbxRhDHo5bgIXPuP2J9OL8D3RwOakTc3xzzNU5K0=;
	b=kkLx7x0/iOMFNnukCY7TCHffk3aUTGLo+ld2b9ZfQmh7eDFpSoVmFi150NF5wvJkNzkQ
	 CNgUNQVatEWD5vEPuh9nw6hkzE0a38+XsYLlPMyQmEY6JHHnn4ss/NPRBQswSumrZb5C0
	 eRXyLBN78nKO59O51/T+NWHpM2SgRTsV18mtB61jHi03dXj9vnRViVPysTC/tUxfdITB/
	 Y52XAnlYUrd8sEOB5LsSK+bqMAgosOQrdH3qpJduKaieNTxnhCwBMbP78UC3Z4FX8vB7L
	 6hZVQDfnOEKMC4gSMQGge9P92QdUYb/HX11AkUk/eoj6Fwv1wLV00Z/vOHAB0v8jlbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V4mDoVvb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D47606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V4mDoVvb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so96622615e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056242; x=1796661042; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7ypcbxRhDHo5bgIXPuP2J9OL8D3RwOakTc3xzzNU5K0=;
        b=V4mDoVvbrM44u+glqhbC4mk38CNatHzYW8vnBm4UsFaCw+s8/SnFYQr4I87iZ4N+ZC
         jHmejVuzBHlljih7Rk/uLr/PplYhSlsivzDuV3C5O9crTMY7MptVNPAcCxZE/APuv7Lp
         YXXH4EQJ7/uqSEcZiTX1nUtSZYQH6Z0OBK+WHSIRAPvJWw1pJTAYsYLAy47msXadIp9c
         pCJjLFa/kCbbi3KNOHrtKTPogsrl4+qljVQX7tkCKNq0MNxa4L4VwkSdJdAQzB/8XoSE
         K4MDrLcTLQG1KVrmVahFJnHnvfhZu+gVSK5q+Rlj9BF0qmpV9lolJgcWUfzPAIGopOas
         tqdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056242; x=1796661042;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ypcbxRhDHo5bgIXPuP2J9OL8D3RwOakTc3xzzNU5K0=;
        b=Tccbt++B81LHmBieA49U6MNTUztnb5pbId/1t87YRqEShBDqFAO8HuPPLpHypo+I4g
         ICY62e1r9CZ/C2FGEXLJErPEyLuEK2AV/p1F+Sblg+JloVB7sfzV1svp9FebGpHeHlqT
         p4nRU1mjkRvok7GNSSJfnZWTTiCpX8AomA5QhsKNxTimkIUvTXIpupJvz0UUr0xW7Q5T
         PeAZyhFFZxMT3KInSC6CTLXvdJqLhoUzqMke5cWnxwWuGXoC4FU+BO4tiPIH26MC0oU0
         MLZwhT+dzwkmC/IjiEK8LdAD9CQdz7jzKRjg+lOXBMHFG2ixiSRBwgjVK5W6ofSAOzXU
         ifgw==
X-Forwarded-Encrypted: i=1; AL+hErGXeaZ7kl1V4hq3lkMRyDQF6VN1+/Zca1Z7ZoEWWK/90aRPYzazda+DKyDOdPSNFCPxmWOSk1bd1RzrleY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m+Gt5PcpQDRZwHhebBZcpkiqMmE1MAz67Y/eNqRN27PyiQZG6
	0jJc3vhxjNL/raBUuJjItafR3svLcVBF6lUbLhFyh9h6//BiONjSTrUvXk4kLGOrDp0=
X-Gm-Gg: AZFdTZdV47Hxj2NHQ6A+Rbh8t6DzfjxMLsz8E6x1CXSAWjjfwlE/QMLvmwT/k5dEmFq
	6Xf+6UX/SaV5cWGEpedWD+b0CwZGw2DQnTnb95ZNossIfVigyAgVjmpx3W5zkDG3NYWtn/hUkpr
	ZlD0yuSx3aw/tgGrjrfDRlSS7GgiAPBJ5gMp+RvIbw6SHJMK2rswRZASUq0xCsZhY7PRjO5zPNa
	13nsCVpO2QDjvU8sz6Z2qFgd/051tURVXd2X/y9jXkiyUVS0p4/hXoegj4ySSsF3z8Qws9G38NX
	TxzODPgwsvLjVu6Q/uCZvuXBhHLXNm2foTLie8o5L2/Wf0+SaosxlciKhPrrtW6rm/6TFOZhX43
	NnBXM4zNRdo3PsQsRlNLtjFwKzhHkGUTcJDx6DJ3vsM1ZVIYAn63UJXtxiYjwYPmVyECeBFMe42
	AbFJGt276gMfrxUqKQ+N0I5ZGbxDk/1wCh2oihg0fuSQu4k4vLMWB2r9aPaCJkKQO52Je+S/Ans
	LGvCmGci1kDOgubB6UFqCyEkcrYyJL/Oco/jw4+w7xTZXeFnZEBNh9JKTsTd+i+d8CcV9tOZ43o
	4g/x9tcOnvfvBcbNJfu6UHUfjcalVontJW3nqSGxBC3JIASuIrRd/n4Oq5o0NvmCrpwU12ho
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr30242585e9.1.1796056241722;
        Mon, 30 Nov 2026 08:30:41 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v8 0/5] iio: adc: add support for the MAX34417 Four-Channel
 High Dynamic Range Power Accumulator
Date: Mon, 30 Nov 2026 17:30:34 +0100
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAKqkDWsC/43R3UrEMBAF4FdZcm0k/033yvcQL9JkshtxmyWpp
 bL03U1W0EqFeHlg+GYOc0MZUoCMjocbSjCHHOJYgn44IHs24wlwcCUjRpgiPeN4itdgcb7oRRI
 cQsQXs3AhaIeNs5iRHrQmknM/oGJcE/iw3P3nl6+c34dXsFNF68Q55Cmmj/sBM61z/901U0ywo
 E4Mhg7eCvr0FkaT4mNMJ1SXzWzLiRbHCtcbUmahY17aHce/OUpo8zpeOMcVEQaEYazfcWLDMd3
 iROVKVeM5QE/4jpM/XPFanCwc8d5IkJ65P8qqLSdbnCqc4oMAzbpe8f113YZrf7arZbXXHTgri
 Va/uHVdPwGn6TUptwIAAA==
X-Change-ID: 20260923-topic-sm8x50-iio-max34417-adc-209e880533fb
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>, 
 Marius Cristea <marius.cristea@microchip.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8856;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=GevTAsf2sY8oKreoiG82WUIdfGP3WhMiAh/seeq8X9g=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaStl3fs3w+GRphAJ6YVIVo6sea3u+Mcx//7h2Sj
 So7v40CJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krQAKCRB33NvayMhJ0VhtD/
 9YozzJYas7JzbfMdLaeUKhifCoaeZbGY052Z7JzIetJ8Wx5VTJ2M4IesITyv9TJn+/9lEr8ac4BRnt
 kEVsDQ3KZ9ZcTo1EmfmNbhKaYnWfYOZGDJxO3gzw4Iv3ElNep600C0j/weCVce7L7vKU7ZSuovMvT0
 I6y90wVIl8HOXlaIaUxwmwyYUO8wZ+bI9zeDStAvppoBr8yV4kd5bRMnTtvjr2MbOicPupYZVyUhXl
 ywvIp0WctPagHXMuGI9Bu3JR8j/HJbvyKPyJIc29s9Ojz72St4DrXmUQpRWa4hz9L4YRtVhLu1RJeU
 i+vj4rtKpHgQ7Fx2iYqtj8X1xomlcXED73fQwQLRN9Y3vawrLXqSVrtSbrm0NbMrV9vVqfnkezCBfW
 dWdDiuysTri8iKk10L1PaDt9an7QXjLL03Ty9P8l/dp65/SZUh7uxTNdc+yiNAaZgpYZXzu+U3YDdp
 rOtzylxn5+sf+UlCLM92MzWHVQ9BGUdzLLy58U6Bzi4j1LF8+Ezik8F63RnuXmgeQbMeKwZ0Pdl/oT
 O+m66segz/KcyEeiYhU6DCc6NWS7qDQP7SJd7Y5M6uZWFsy9+E1+h8f5qII6/GErGtj2Bd25knM4U5
 aXTHOiF9tw/bzAxxIsgDfiWI44dJ+Jg31+8alNueqIvmjljX5yljVVHzAGjA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The MAX34417 is a specialized current and voltage monitor used to
determine power consumption of portable systems. The driver supports
getting the channels voltage, average power and accumulated average
power and energy over an I2C/SMBUS serial interface.

The MAX34417 datasheet only specified on how to calculate the
accumulated average power, but with the Sample Per Second rate
we can easily get accumulated Energy in Joules.

By default the IIO driver only supports single-shot Voltage
and Power sensing, but the accumulation can be enabled by
enabling the Energy IIO channel which then enables the
Continuous Accumulation Mode.

The counter is common to all channels, so when reading a single
channel we will copy all accumulators to registers, so in order
to permit reading individual channels we must accumulate the
other channels in the driver when Continuous Accumulation Mode
is enabled.

The get_unaligned_be56() helper is added since we effectly
get an unaligned 56bit value from the HW.

While Analog Devices originally provided an HWMON driver for this
IC, using IIO makes much more sense because it provides
much more flexibility to support getting the power values
and will make it easier to support trigger to dump all
channels in a single shot and then support the Bulk Update
feature to update all MAX34417 on the same bus via the
trigger mechanism.

The v3 implementation has been completely revised since
v1/v2 to better match the capabilities of the MAX34417.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v8:
- Add MICROOHM_PER_MILLIOHM in units.h, new patch
- Add missing delay.h include
- Define MIN/MAX/DEFAULT_RSENSE with MICROOHM_PER_MILLIOHM
- Move overflow after cam_mode to optimice struct storage size
- Ignore overflow in read_voltage() 
- Also reset MAX34417_CONTROL_OVF when switching out of CAM mode
- Reset the accumulaters after the CAM mode disable i2c commands
- Add ABI documentation
- Link to v7: https://patch.msgid.link/20261123-topic-sm8x50-iio-max34417-adc-v7-0-d8f87edc5086@linaro.org

Changes in v7:
- Added _UOHM suffix to RSENSE defines and drop comment
- Rewrapped all comments to all go up to 85 chars
- Separated the delta_us declaration and allocation
- Now returns IIO_VAL_DECIMAL64_FEMTO for ENERGY scale to avoid loss of precision now we return Joules
- Added local propname in probe to simplify code parsing DT
- Dropped single-shot accumulation, now we accumulate in sw until energy channel is disabled
- Overflow and acc_count is for all channels, and an overflow on any variable will error until disabled
- Added TODOs to explain how to make capture longer and properly handle HW overflow
- Link to v6: https://patch.msgid.link/20261105-topic-sm8x50-iio-max34417-adc-v6-0-63b4e8279633@linaro.org

Changes in v6:
- Fixed sashiko comments
  - Fixed the binding example indentation
  - Added a timestamp to make sure we don't call UPDATE in less than 1ms
  - Switched ENERGY to return Joules instead of mJ, simplifying the scale formlula and use IIO_VAL_FRACTIONAL_LOG2
- Dropped using SMM and using the default mode, simplifies the process for same result
- Added software overflow check
- Switch to s64/s32 everywhere to make sure we don't mess the sign since we return signed int values
- Added readable_noinc_reg to mark the data regs as noinc
- Added explicit comments on the OVF check, UPDATE sequencing and byte0 content
- Dropped the channel type in the channel label
- Moved the DT channel probe into a separate function
- Link to v5: https://patch.msgid.link/20261102-topic-sm8x50-iio-max34417-adc-v5-0-0ffa5e5f2d5c@linaro.org

Changes in v5:
- Collected review tags
- Fixed patch 2 commit message
- Added sysfs.h include
- Finished all struct max34417_data with .
- Added explicit MAX34417_CONTROL_REG: to is_volatile callback
- Added local *map to all functions, shortening regmap calls
- Explicited the 1ms UPDATE delay for manual mode
- Simplified max34417_check_ovf logic
- Simplified acc_count == 0 logic
- Used iio_val_s64_decompose
- Used regmap_update_bits to compine regmap clear and set
- Added switch instead of if/else for IIO_CHAN_INFO_SCALE
- Changed max34417_calc_input_correction comment and return type
- Switch to rsense_uOhm
- Return -ECHRNG for invalide channel count
- Link to v4: https://patch.msgid.link/20261028-topic-sm8x50-iio-max34417-adc-v4-0-d4baaf3ee903@linaro.org

Changes in v4:
- Fix bindings with Conor review on v2
 - Rename to Analog Devices and "adi" prefix
 - Move reg before #*-cells
 - Remove "label: true"
 - Make supplies required
 - Update DT example
- Rebase on linux-next
- Fix RSENSE defines
- Drop dev from max34417_data struct
- Move acc_count to u64
- Add regmap writeable/readable/volatile callbacks
- Use regmap_set/clear_bits() when needed
- Fix MAX34417_CHANNEL layout
- Drop useless comments
- Move i in the "for (int i...") and use i++ instead of ++i
- Move mutex guard into iio callbacks
- Use lower_32_bits/upper_32_bits instead of FIELD_GET()
- Use div_u64() when returning the Power scale to make sure it runs on 32bit systems
- Reorganize the get_label() callback
- Use devm_mutex_init
- Drop fwnode_property_present(node, "reg") before getting reg
- Rename rsense variable to rsense_microOhm
- Drop !rsense test
- Register iio device after device init
- Add comment about supporting MAX34407
- Link to v3: https://patch.msgid.link/20261013-topic-sm8x50-iio-max34417-adc-v3-0-d3604ae4a229@linaro.org

Changes in v3:
- Implement Continuous Accumulate Mode and default to single-shot mode
- Fix includes
- Better define Rsense and default rsensd in driver & bindings
- Define all read length and offsets
- Define the SPS bits
- Fix comments first letters
- Fix max register
- Add ENERGY channel with shared enable for Continuous Accumulate Mode
- By default reset the MAX34417 counters for each readout to do a single-shot measure
- Handle zero counter
- Add get_unaligned_be56
- Use get_unaligned_* macros
- Better handle the DT properties and report errors
- Reset the MAX34417 at the end of probe
- Link to v2: https://patch.msgid.link/20260924-topic-sm8x50-iio-max34417-adc-v2-0-9a0609e72f5c@linaro.org

Changes in v2:
- switch to shunt-resistor-micro-ohms no more required
- removed gpio.h from example
- Fixed max34417->MAX34417 in Kconfig and comments
- Added missing includes and remove unneeded
- Fixed typos in comments
- Switched to fsleep()
- Better aligned max34417_read_power declararation
- Handled 0 acc_count
- Switched to GENMASK_ULL() for 32bits systems
- Added missing empty lines
- Moved the input correction into a helper
- Set default input correction for all channels
- Switched to dev_err_probe() to return from probe
- Switched to device_for_each_child_node_scoped()
- Handled invalid shunt-resistor-micro-ohms value
- Link to v1: https://patch.msgid.link/20260923-topic-sm8x50-iio-max34417-adc-v1-0-41d4ba1bfc41@linaro.org

To: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Michael Hennerich <Michael.Hennerich@analog.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-iio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux@analog.com
Cc: linux-doc@vger.kernel.org

---
Marius Cristea (1):
      unaligned: introduce be56 unaligned accessors

Neil Armstrong (4):
      dt-bindings: iio: add: document the MAX34417 Four-Channel High Dynamic Range Power Accumulator
      units: Add MICROOHM_PER_MILLIOHM
      iio: adc: add driver for the MAX34417 Four-Channel High Dynamic Range Power Accumulator
      docs: iio: add documentation for MAX34417 driver

 .../devicetree/bindings/iio/adc/adi,max34417.yaml  | 103 +++
 Documentation/iio/index.rst                        |   1 +
 Documentation/iio/max34417.rst                     | 131 ++++
 drivers/iio/adc/Kconfig                            |  11 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/max34417.c                         | 848 +++++++++++++++++++++
 include/linux/unaligned.h                          |  27 +
 include/linux/units.h                              |   2 +
 8 files changed, 1124 insertions(+)
---
base-commit: 3aa473a0286ba2d9d3d8f1b45af8ca7289d6b26c
change-id: 20260923-topic-sm8x50-iio-max34417-adc-209e880533fb

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

