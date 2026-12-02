Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196758;
	b=GtaKisTKFUuEENtC5KAiudkJS5iasz6D7jSZmxR4ZuBP3qk+Q31ujhgm0uAtqYpoVABR
	 WwA1hvPJn2m9marvsR8fSX5aPipuTtjk2imTDAWgf8kVzWsbdhJT7eBwuKnTlZ+9XLWL9
	 g5MTVEk8CF9ScKQBsrTzBXTa9cyPqgDu3P8irloTCKeRinMUOxziEOH/jzxYpZ3FAkP2K
	 rfw/N5kMk5okfYvwdY1JTkJjWMEi3XhcWF8qEF/ldsVVnyC0WFj1x2C7ApsbDcBVcT0fC
	 dlhetPH4KUQoW7IBWV5LXSjxmzzX8a4mK+wXkzNyc+O00uJyeTZ9LwhGFxVhRp3OoDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngHZQyDj0J+7Z8FOuiBLDsLW+0cjmUAlOW9GAe5Bd4A=;
	b=0nT90+BJ4U3PdJdd6t8oRWuPcO9Z48uepblI6jer10qkTl/3jFq1qJ97ziSyxXkO1Yc9
	 7JxmVAiGG3acXQNfgzw0JQXpYeB5wkhKYsqZiyCSmDGc+eBgmU/KVR1JtY8UbZ0mNNHPQ
	 tVbxb5BZITkuwmht0VOALRIv/GBahqMrFuyWNfRZqHFm9nZH51IekB0hVNYn5DHAJVTki
	 H5dsb8568dAgazvP2nFTImlLpug4xv2eAOpQAHWhrmu+qohlLGXtXlLuQ6GNVE9o2h5YD
	 Alpux41PRs20zx2A3NAvGUQcgBnY3/s8BD0qdMYHdyb/8s5Iy19KcpWWScDqwcI1DdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctmPdDiN;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862E6606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862E6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctmPdDiN
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b904d10882so5275359b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196757; x=1796801557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngHZQyDj0J+7Z8FOuiBLDsLW+0cjmUAlOW9GAe5Bd4A=;
        b=ctmPdDiNU4vwW5RaO2hFRhJO9N9he3TS4rC9JVxmtbulUQ4s5Ij/yf4QL37z3Ytw0M
         mRMbmqU1j31agxpji+RLBblGTHLz/Wl5od+PGFcPr40ro852ahNSAuvt9zO6de32o47r
         YAHVyYsq34nx+IiZoHCzgrSoLuiPl2R3LlkSxSK/S41ivNhs/0D63ttpbdnVYVKBcnrZ
         VO7cI9rZ9adPZaCE6hFfwl2qq8obk9OuN+wIBduA3dbiricgl42d1I4l0uhWw2NsPIF8
         JjdxImSzC8cYjUu0rJS6msLJ+0ruO7PmokcLwQKlXZ/oJeWXffCdR3w25D7A0rs1Ubj0
         5Iyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196757; x=1796801557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngHZQyDj0J+7Z8FOuiBLDsLW+0cjmUAlOW9GAe5Bd4A=;
        b=dYs7cXLf8kUgE08XFnhI2olwLbvoKCC7oqFZx4afNFAyoOm7z8gVvslxAtHO6VgQUm
         fQsd1e0t/3oOVeEbsYD7TxSFlS4XN7JyA5r0H1NxszY+cjHL7shWstaSQmri5xMJWAVe
         6aGtYsixpD82dKyQ14/qGMFApzG7RIA8c/qS+pWymtgktxO0fFte4I6d1q4MsqmBIKOX
         0ziv3qSoHOuBu2zm4JO/pVNk7zF16vE3HaBngnBrXY0tX9RAa08h/5HZabIwttIodk5/
         0sf1LmWgKYI/mqw1WyZcsXtcvvw+sxlWlGF3BsF5uD+8hVr8NmuarirIskD3OCsRlwze
         WeKw==
X-Forwarded-Encrypted: i=1; AL+hErG5/I7FMAdbgx8qmRLT8WP32wzVOwhhWcKi5B3SFhSGgM90/3AvTVcBYy5pKSRgAQkm7Dzdy2cwocIYQIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hV8STz20MhQM8E2JXFHGejrGZPPQlUpCF6U8/8z1wGzDsWO95
	hdWouHSJmHuoPqENnc+FsqjlrIk1gL1Mv0b9SWZoPZBvmOONkTMqdgq/
X-Gm-Gg: AZFdTZetattaPhq3Ecu9UcdGDDPHl+GZg4VNdY0vNVNGcW0/fX7pKLwnajEU5WS+eNx
	/TIiFr8GM1RK/XwSV8PVbYM9HLAeCHL4NBCYAvIyZqRKwo/A7DnUZtmkNYsKfx1765z7FZuXvtP
	s/OhVYJYDJirCEwp0sOJPqvi3UnhZ1t1SxVoiXGh/30x8aw9PpelSCaBeidb9T7PEPt/p5URFul
	FaSzTLyqKPv11KqxFMqEuc7CNuBoJKHp1pLMWWQHaeOzsLSmg1kH7mua7kyZ2UlMJT56Zt6xzRL
	DqfhXQZ2GklBkzC/Y1VhedvQxl6qHoWgKXmPH1phjWOiGAV3MhLXuCjYL3eU9u4wXoNZu4sKGe0
	kteLXZ28/fq8xYcEJ+vOPr7vpgeKjQgXcgpv2lsyFSGq+n5nl9vDAfcCJNiKys1FLRlG9HkXWFK
	vvowXwSIKQoFEfHyLcMnxRdGlfscmtH5YGlHxieGWfcneq232btLHrPekSxI/A5yyH0fek26wNt
	SWQFdT3XstQnpZcNJI4Kh9YwysgxKjwpiYwe4zAZX8Nac7TfkFyDp/LhoWSrMiiBM4SBDD9u2vR
	elHwOUGyAmaQ+/sjZaD632GEcw7yMSKttvEQWLK/q5M7Hagd/RXWW1anQ6S4G1n0fSu+DEXcpCK
	GdxbvLxV4yy8h+3k+5vBvBJUykTzD/Js5y3esuwVH
X-Received: by 2002:a05:6a00:6d58:20b0:886:9078:546 with SMTP id d2e1a72fcca58-8cf8cbc7aeamr21057492b3a.26.1796196756734;
        Tue, 01 Dec 2026 23:32:36 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:36 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 3/4] selftests/alsa: Test the sequencer UMP SysEx conversion
Date: Wed,  2 Dec 2026 16:32:14 +0900
Message-ID: <20261202073215.2588603-4-sammiee5311@gmail.com>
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

Check that a SysEx event from a legacy client reaches a UMP client as
one packet with up to six data bytes, and as start, continue and end
packets when it is longer. Also check that a SysEx split over two events
continues in the second one. The six data bytes in the first packet come
from commit 952b13c21523 ("ALSA: seq: ump: Optimize conversions from
SysEx to UMP").

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 tools/testing/selftests/alsa/seq-ump-test.c | 67 +++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/tools/testing/selftests/alsa/seq-ump-test.c b/tools/testing/selftests/alsa/seq-ump-test.c
index f2051777a9dc5..a0855dd451c2a 100644
--- a/tools/testing/selftests/alsa/seq-ump-test.c
+++ b/tools/testing/selftests/alsa/seq-ump-test.c
@@ -145,6 +145,34 @@ static int send_note(struct seq_client *src, struct seq_client *dst,
 	return 0;
 }
 
+/* send a SYSEX event, with the data after the event in the same write */
+static int send_sysex(struct seq_client *src, struct seq_client *dst,
+		      const unsigned char *data, int len)
+{
+	struct {
+		struct snd_seq_event ev;
+		unsigned char data[32];
+	} buf;
+	int size = sizeof(buf.ev) + len;
+
+	if (len > (int)sizeof(buf.data))
+		return -EINVAL;
+	memset(&buf, 0, sizeof(buf));
+	buf.ev.type = SNDRV_SEQ_EVENT_SYSEX;
+	buf.ev.flags = SNDRV_SEQ_TIME_STAMP_TICK |
+		       SNDRV_SEQ_EVENT_LENGTH_VARIABLE;
+	buf.ev.queue = SNDRV_SEQ_QUEUE_DIRECT;
+	buf.ev.source.client = src->id;
+	buf.ev.source.port = src->port;
+	buf.ev.dest.client = dst->id;
+	buf.ev.dest.port = dst->port;
+	buf.ev.data.ext.len = len;
+	memcpy(buf.data, data, len);
+	if (write(src->fd, &buf, size) != size)
+		return -errno;
+	return 0;
+}
+
 /* send a UMP packet from a UMP client */
 static int send_ump(struct seq_client *src, struct seq_client *dst,
 		    unsigned int w0, unsigned int w1)
@@ -286,6 +314,13 @@ static int send_events(struct seq_client *src, struct seq_client *dst,
 #define SEND_UMP(w0, w1) \
 	ASSERT_EQ(0, send_ump(&self->src, &self->dst, w0, w1))
 
+#define SEND_SYSEX(...) do {						\
+	const unsigned char data[] = { __VA_ARGS__ };			\
+									\
+	ASSERT_EQ(0, send_sysex(&self->src, &self->dst, data,		\
+				sizeof(data)));				\
+} while (0)
+
 /* RPN 0/1 with Data Entry */
 TEST_F(seq_ump, rpn)
 {
@@ -504,6 +539,38 @@ TEST_F(seq_ump, c14_program_bank)
 	EXPECT_PACKETS({ 0x40c70001, 0x09000304 });
 }
 
+/* SysEx of up to six data bytes goes in one packet */
+TEST_F(seq_ump, sysex_short)
+{
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0xf7);
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0xf7);
+	EXPECT_MT_PACKETS(3, { 0x30030102, 0x03000000 },
+			  { 0x30060102, 0x03040506 });
+}
+
+/* longer SysEx goes in start, continue and end packets of six data bytes */
+TEST_F(seq_ump, sysex_long)
+{
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0xf7);
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
+		   0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0xf7);
+	EXPECT_MT_PACKETS(3, { 0x30160102, 0x03040506 },
+			  { 0x30310700, 0 },
+			  { 0x30160102, 0x03040506 },
+			  { 0x30260708, 0x090a0b0c },
+			  { 0x30310d00, 0 });
+}
+
+/* SysEx sent in two events continues in the second one */
+TEST_F(seq_ump, sysex_split)
+{
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08);
+	SEND_SYSEX(0x09, 0x0a, 0xf7);
+	EXPECT_MT_PACKETS(3, { 0x30160102, 0x03040506 },
+			  { 0x30220708, 0 },
+			  { 0x3032090a, 0 });
+}
+
 /* a UMP MIDI 1.0 client gets the CCs as they are, RPN selection included */
 TEST(midi1_passthrough)
 {
-- 
2.43.0

