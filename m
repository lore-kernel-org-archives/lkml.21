Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475416;
	b=c39ErHWbF3WzzHM1zYc+4I4TjBrceA5Mslrs3m9HNTnBi5zV2cFmnPmGiEzKR09Jbv/5
	 iiedNjBpHbldcvSNAVs5GKM/XBBmzA1TJhGI2l26pISIo5OVOzytEFSLesB0Qk3uukZs8
	 ozAQkbMffIpDKkoolKsQGIkw7to8ppnD5WoOqvnWp/QegidVaesD71uxRip8V0q9WawRr
	 kNHTzwvf3Z4g1HYaDdriVAk9ZZZY5GrfrbwelLIGg/8EyAImhKClRbaIAJPKionns1rvE
	 lCffpPTiAtjemv7qISF1zsqgbghLzlSa6YzCmB2PN4xDsSNFeZJy1oCaTt4BsoaY9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475416;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0XBoBPctI/ZYyuKMR0hCbAerOdboBC/72FiKrtxg+10=;
	b=Oj1S1HzZQznvn3wHxAJH3szyxmmQH4jKtGPkWEo4mGFjuSR5b2A2nW6zEiUlEy3L9kbi
	 mhYlegyW3N++NHGQoZWlws96XF6tPGrQRobr7Rajf8i5GeJAlqgHgBzKrz9L3dGr6KpsZ
	 QGbZcXGB1QJlPmj+wDn3G2aOKYmdTu4BVlpMBNS0AVCGmyF5B2qQ0c1j8ylyELRrlCOJR
	 e14WaFtJA9y191h9r9DMeIE998bYv02nTz0NZHn6S33G0HZr0tpv7wEQjbkZ1W5tlxU06
	 yzu2oyst+4NFaVWDffdW0e8HrwULzfOMFkpx9NCyF03Z1NRxoncu/jyVsorkZ6vOtxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MTax4IJJ;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E72606A684;
	Mon, 28 Dec 2026 16:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E72606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MTax4IJJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0X
	BoBPctI/ZYyuKMR0hCbAerOdboBC/72FiKrtxg+10=; b=MTax4IJJuszrrrKad7
	Btqoh9cS9Sv2RnFeLwoFuQ2uJskF9wTwkJ7nUsvNhYqmlIaYfFUWyI8V3+de2BH+
	hbhuIznvF/OGjbLlI824/ZY5Q/lx6wBeHMaVZS8rkZX8sxl1lptrSO7/THwpw1sw
	8xK8ydFFMJtc4ZxiU55TerHxY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB3qCeMjjJrGViZOg--.19446S2;
	Tue, 29 Dec 2026 00:30:04 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 6/8] arm64: dts: qcom: y700: enable SLPI, CDSP and Venus
Date: Tue, 29 Dec 2026 00:30:03 +0800
Message-ID: <20261228163003.6764-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-12-dts-cover-20261228@163.com>
References: <river-v2-12-dts-cover-20261228@163.com>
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
X-CM-TRANSID:PigvCgB3qCeMjjJrGViZOg--.19446S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrWruF43ZFWfGF1kuFyUJrb_yoW8Ar18pa
	s7Ars7trn3uF4xtFyYv34jkwnxZws5Ja9rXrnrZ3y8Kw15ur90qr95tFn3uF4UKFZ5Wa1a
	yFs2qrnY9F4ktaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUJ5rUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AwuMmsyjowTVwAA3j

SLPI hosts the Snapdragon Sensor Core used by libssc and iio-sensor-
proxy. CDSP and Venus are needed for the camera/compute and Iris decode
paths. All three use firmware already present in the initramfs/rootfs.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
index b7d84aeb4..74de61b6b 100755
--- a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
@@ -672,10 +672,10 @@ &camcc {
 	status = "disabled";
 };
 
-/* CDSP is unused until FastRPC/audio bring-up. */
+/* CDSP: used by the camera/compute stack; follows the tested Shio Y700 setup. */
 &cdsp {
 	firmware-name = "qcom/sm8250/cdsp.mbn";
-	status = "disabled";
+	status = "okay";
 };
 
 &gmu {
@@ -1003,10 +1003,10 @@ &qupv3_id_2 {
 	status = "okay";
 };
 
-/* SLPI sensors are not brought up yet. */
+/* SLPI hosts the Snapdragon Sensor Core (accelerometer, gyro, ALS, prox). */
 &slpi {
 	firmware-name = "qcom/sm8250/slpi.mbn";
-	status = "disabled";
+	status = "okay";
 };
 
 &tlmm {	bt_en_state: bt-default-state {
@@ -1117,10 +1117,10 @@ cpu7_opp22: opp-3187200000 {
 	};
 };
 
-/* Video decode is not brought up yet. */
+/* Venus hardware, driven by the mainline qcom-iris V4L2 decoder. */
 &venus {
 	firmware-name = "qcom/sm8250/venus.mbn";
-	status = "disabled";
+	status = "okay";
 };
 
 /* UFS: disabled for bring-up, it deadlocks in error recovery after devfreq -EBUSY
-- 
2.43.0

