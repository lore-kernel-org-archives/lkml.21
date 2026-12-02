Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196762;
	b=hpTQNA6l7KalhUF/WDvXHh2xc8Q6eRHK/WF5DTmRLFaIc1SPuvW/Q4dm5l497V/G6fcy
	 S4EBw+lPYc3hRYmhn+RvLTSY4Qo/NLNFi+P4qtCrG+jMh/1th/A8uRIlTdkKGqSi2hkE0
	 MN+vacXZXB5b4VHO0PVwghq0FFK5ov4oosTrXLPm7gc88SRPhkEj/Wi+hwwc/oek40dLD
	 c5kSjTwoMwAt6GhyinXFc+hJ0T3pGKb6DYbPQ69LdpfaOsbHIJvfdNXX1EAJ5TuuHCUxc
	 ccNGZycZO5BonkDN8zaXlbjFSxwEkxNiDtZ7xYA0qnVTXWFU5CXMPTrJRMYiniFFnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
	b=Dh8OkY9MO5Nibh4haMWEqmtaCYAO9O9iHQ9RoKdZlpMxtzbUfzPtMvjcsUH1qu3g5Bi0
	 2jdDrubiYmitUr7PCQ7O0I3cVn26rRZQejvBZHqjttgu/oG0XiG9aiP+jUdPb9xeSYdQG
	 yMVe9asDWeWJx0uL3mLnX1uhokn/oBvXyRQ2prIuy+EwlaC+8jsscHpYy8hcQ/mpz1/3j
	 6BMr6oLaf3owo2wSvhATy/t5fjRdQMQzkOXvk1niwf188qoyhJ8kwa9oqj6pKlg6axA49
	 aE5If5D0/GJT9iY7oh852x9y45obXj19wMMl86hpDLwEf1j79dTfeuTiFiBgg0BFb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGcIO4US;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5712D606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5712D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGcIO4US
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so5070056b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196760; x=1796801560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
        b=lGcIO4USXxiSopFhUJqZb2WOuAQhIQHWv0D3BqXhgXVbCIWU9bEqXwwZT4Qg9tZrst
         8oHTjp0AEob9qNEpbUHL9Wuyt+3gzrDAdFVj0JZ4QR8bUGp8uMTiD2vDfAJuvSUCCI2g
         IpQTfrZOqg1COIIj4XkFN5C6Q18K+ic9GMwtY6Jm6MZRCIlLhBZQsH/pF2YYibmjgbQB
         NhWsV9peGCS/S251fs2qOwnZJCioQVMoSfUsOsw5O4SdqzhaTtdmGiwZR5lwBjCGrn7Y
         iMMBqHxBCTWgW/yhRbhe2lqHHIPpLgLwgnRTo4YwqEp0SvwVuNVQI0q42PnLv351IBsb
         hEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196760; x=1796801560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
        b=OBcYzd5LnMlDgYPQ5tTvFi1cIN7KEOxtqPuqtGVyTl/ES83UHfPe5z0a5CjyU1kv8y
         b8cMUY24bUj+Zgb9zqrM0l2pxmRNMQ2DYAhkHFIxVzi50GP6DvQK+hzfanFeC7iX12hG
         wnCd2n7kQ1oGEEXFXy2QjEwr09kXROCRxqHceiZ69mUrEDOCbszT4n1flBEbY+W4FX0X
         5gblMYE00ntnS3QCKhGafIA2E52POwtTsrXYZgpSsW29CJBywMoIkYGEqQg73EndMCMD
         MuQWRatMMg7ck70YsZAKHvS0IqhrClYpx/ouHqdoIkaUJpP1D3+t73ePDISZB+ZMB30M
         pBwg==
X-Forwarded-Encrypted: i=1; AL+hErH2z+p3O0KHskqaaUib6dsTHK/b7nwGa7WjjsmbAUyvw3yBJfoOgAYg7eAeDat3UO1GD/XJRNsrJPrEuhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AjKOIN3af5hMGBHkfcpukl/AYrxMvhonUfx3OiLDDDNKpKSi6
	QvFeQfqUSqJSSF7Bap7uY1tHHAKKxAgUS+mzjf6pkv4Ku9MrqOQm0ssP
X-Gm-Gg: AZFdTZf5Q/lgyI3rd5008/Yyd+jnrqjuMskSbLSyDLZd/AkvFUsKUj8wPM2JhZ+26dv
	RM3m7PhRCCWw8TN0dwSxo3qBlpzRJBIVIohSUkO+veySGAoAALQjy+HZEianSRdUbTv1mQTyKF4
	Zb6ANAvNhjK4fBKvJciS1U6lVfkEMcdDlFRuivFYv2I0U6+FaFEiPJgCacz9eTthTIVsLgsb1jh
	yvR5ZW3yHed3dY4F9QlxOooB19NjtOyPC/W9gnSaK3nxJzIBONTjduoJNe8LPbSbFer9q6uOnLe
	6n8fzrmZkavVaEP4qQpNB6HAl1hj+Ler5YBvwOH5yFl2LOf/Ld7CcFcy3REikPLjuadmBOHo1KN
	Hr1b2VY+V7VBmKI64S6qeKpVvle2LIBQVP48rbOUi1qA1bRYcTWLC3Mptj3gMAwY3b6wbQCffN2
	tC7HlhzWxLPh3K/2bWVMk0CglU1VvpRGYM3hgNv+oCD3yqhmNlInVsn0CtPKLBM/9LSyqbIfaRh
	2435qanxkSvUYziOrtGZOXLDPQ7TbiSOjlNsw+H4PE/ctpKQ2x0zJAmNcOm8xNLkfWHwXvDMyEF
	h8iZAu5wD1IZX3brCG2R699vC6gQruvL3/RZ2VVW5R7oGRJaZxa6uiG0oS1L9i7YG4EjEkCQ3pH
	D01frKPSj05XYaxnkNUxu2wsJvxscBhG4I6dXmdZK
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id d2e1a72fcca58-8c87c672510mr36828094b3a.30.1796196760513;
        Tue, 01 Dec 2026 23:32:40 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:40 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 4/4] selftests/alsa: Test the sequencer UMP system message conversion
Date: Wed,  2 Dec 2026 16:32:15 +0900
Message-ID: <20261202073215.2588603-5-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073215.2588603-1-sammiee5311@gmail.com>
References: <20261202073215.2588603-1-sammiee5311@gmail.com>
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

Check that a song position, a song select and a system reset from a
legacy client reach UMP MIDI 1.0 and MIDI 2.0 clients as UMP system
packets, with the song position LSB first and both of its bytes.

These were fixed by commit edb32776196a ("ALSA: seq: Fix incorrect UMP
type for system messages"), commit 700fe6fd093d ("ALSA: seq: Fix yet
another spot for system message conversion"),
commit 310fa3ec2859 ("ALSA: seq: ump: Fix swapped song position pointer
data"), commit 9d65ab6050d2 ("ALSA: seq: Fix missing MSB in MIDI2 SPP
conversion") for the MIDI 2.0 client, and commit 55fac50ea46f ("ALSA:
seq: ump: Fix missing System Reset message handling").

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 tools/testing/selftests/alsa/seq-ump-test.c | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/testing/selftests/alsa/seq-ump-test.c b/tools/testing/selftests/alsa/seq-ump-test.c
index a0855dd451c2a..5745cfd522972 100644
--- a/tools/testing/selftests/alsa/seq-ump-test.c
+++ b/tools/testing/selftests/alsa/seq-ump-test.c
@@ -262,6 +262,8 @@ struct event {
 	{ SNDRV_SEQ_EVENT_CONTROL14, ch, param, value }
 #define PGM(ch, value) \
 	{ SNDRV_SEQ_EVENT_PGMCHANGE, ch, 0, value }
+#define SYS(type, value) \
+	{ SNDRV_SEQ_EVENT_##type, 0, 0, value }
 
 static int send_events(struct seq_client *src, struct seq_client *dst,
 		       const struct event *ev, int n)
@@ -571,6 +573,14 @@ TEST_F(seq_ump, sysex_split)
 			  { 0x3032090a, 0 });
 }
 
+/* system messages are UMP system packets, with both song position bytes */
+TEST_F(seq_ump, system)
+{
+	SEND(SYS(SONGPOS, 0x1234), SYS(SONGSEL, 5), SYS(RESET, 0));
+	EXPECT_MT_PACKETS(1, { 0x10f23424, 0 }, { 0x10f30500, 0 },
+			  { 0x10ff0000, 0 });
+}
+
 /* a UMP MIDI 1.0 client gets the CCs as they are, RPN selection included */
 TEST(midi1_passthrough)
 {
@@ -729,6 +739,24 @@ TEST_F(seq_pair, ump_midi2_to_midi1_rpn)
 			  { 0x20b10609, 0 }, { 0x20b1260d, 0 });
 }
 
+/* the same system messages to a UMP MIDI 1.0 client */
+TEST_F(seq_pair, midi1_system)
+{
+	int skip = 0;
+	int err;
+
+	err = open_pair(&self->dst, SNDRV_SEQ_CLIENT_UMP_MIDI_1_0,
+			&self->src, 0, &skip);
+	if (skip)
+		SKIP(return, "UMP sequencer client unavailable: %s",
+		     strerror(-err));
+	ASSERT_EQ(0, err);
+
+	SEND(SYS(SONGPOS, 0x1234), SYS(SONGSEL, 5), SYS(RESET, 0));
+	EXPECT_MT_PACKETS(1, { 0x10f23424, 0 }, { 0x10f30500, 0 },
+			  { 0x10ff0000, 0 });
+}
+
 /* UMP MIDI 1.0 to MIDI 2.0: the bank select CCs go into the program change */
 TEST_F(seq_pair, ump_midi1_to_midi2_program)
 {
-- 
2.43.0

