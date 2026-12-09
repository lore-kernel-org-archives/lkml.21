Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802363;
	b=VIv3iUFavOqvvAAypL6da+OlycbpfdFqCGW8sEfGBW/jNr4qZYEHmaiOpHF9l3GP51Jb
	 yWV6DJXRT71tIY82a8RRQkTSUOIoWxTYAas8SbjVrwQWdkAtQ8cboBHqKPNuW4lj082L5
	 /ZdvTwfHfOubry4w0svd6q/gIJ0shmM0IGqKQWiL9TCuV9IvoLCg0ooXlNgSqU7wDmpGQ
	 sbdMP6x3LNcoPL7M6rjMbDNN+UenUqDXxxcOZIPNxZqm36m+sEzVCMIAOQ5P5jxkqobrG
	 aDA8sf+7IB6vs9A7vFKJnqHYykdHTC72+VCwvABWnAOWUT6BJZr8x2rWVzSyZR0DJdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z5zEwgiyHdpnsl2wSqgVxGxUOH09NGN8wWuWaM4mie8=;
	b=cpi9E5kLgqA4vV8b2xBsHZlYiIGVaxmCGC3BIYwU6mMNr/YeMPl0GZ5hGbt2DabsrE3S
	 6b5VecKwpWApvsy4ZnYf5S99rnEUA7xKnFoDWpk3zAgnnWTrbZFjObtqPkwYlH0aErFmb
	 WrHHK7JE9pC+LHdT+daPafk0T4t1SE6AroMN/HEYjjGBxB9iNXQs+RC8OMNzfBfgUljGa
	 BuxhIKIAgvWKglVfg1VwuZrFsSUrE4fG0wK7P7a/B3OReIyhnyH/kgWAqckfOHAfYz1EE
	 XWMqS422HPbmiQB9BpKQxXGXVTvxx4lpl0vwdfq4A0csuQl9BiNlLP+Mxxf3VdbOuHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCYMMG96;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A3E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCYMMG96
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so173923a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802362; x=1797407162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5zEwgiyHdpnsl2wSqgVxGxUOH09NGN8wWuWaM4mie8=;
        b=lCYMMG96IQC5J7sx0SHAhlWaNsb+6dctSSYaMckm8eCi7v4zBwhT6Rq9flaP7Og5/U
         PiS5mff8y6PKPSlL6ogvtVtk25gfy1H+FwqZJGVimcDXodpIzToXJk3hEykcBl7dmNej
         1NTEbt252gWXVlV0MAYOE9D1zHpG1tJQ4fT3OKlY90LvqSEMjCQ9qmj0emCwnZ4de3z2
         SEulxF4RTdhdUyUuRooY/EzRqnPMEHTQ1Dd7n7SWkko/aaxdlTUuJpLa/OhXAX5HkwGN
         RFD8Mqsthqxy07oYrPhacKjqe4tM0XtfZpOZ+OlGenMP5C1zWQT4nr3UmTXAMwr/4uOe
         dJMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802362; x=1797407162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5zEwgiyHdpnsl2wSqgVxGxUOH09NGN8wWuWaM4mie8=;
        b=AirPAv1g2jfgVO0F3AQYNDuO7WrQpZUxWNk5QcHx6iA3tdDh6vBJQyLRURX6nCmcbY
         AZ8Q3W5W2Smki53cdYhon5FMTyG6wbuLDyWJyhH/ftXqfAOK5Q9xp7Bfim0YiNx5WhKC
         kkbvlDhqpocuNcqHJWKrHmkzdrcj3lF8aYuTCeJRJkOmMZleUX/YL8mi6XQAJr2ikdD8
         7w/gXrn1OQRaSsYzugQdJNgNkNQ3AwNtoInkpg93OAHsi2D9cphpKJwdRvtoGyzFr8dn
         Lr/YFL4ReydnmKiorZJhNbDtSUsqG/LmMbsLm2THOk/JZ9aTgKDk1zG8GAXPmV7PAHyG
         5F6w==
X-Forwarded-Encrypted: i=1; AL+hErHu7k1ohl2KXUZTpmlWqjBt80YrnCU5AN+UrYOrTHdBiF9uwvnj9WOwgaF1I/4bVssluuhkrmnTD46JWu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3wT8ETx6TudtIS+f+O6NvdhUfxP2oRY1DIDx9HJY5KJZMkK1Q
	7QFmXQvtY7673bBiQLLdonLlcsIFhbdceU8vGSoA9luQ91vcvM6J0ppH8IYvGJTNHZn060B9
X-Gm-Gg: AZFdTZfQF0D8N1p43Gfy0+eu/SGcEvHnERbB8m5vrC3WnEV9+iuzfLpMODb3aaIb+5w
	MuyVDzlm8eOKQwFDPaNrCjeCrWfgoCe42HQ+01HdyQJR4vM1JLsRjdrVi0FZLugFA6JNifpCCpM
	DTn21TRiP4CZUe3gHaqE7CiD7FIlxtyOm3ya1DKnSYjNRN5pcYfk2CDwVXdBwanrNvSPzkmJIzb
	+gjWiHaqYziFn4Bc6rz/rzFkfbxtURZGTl1M9u+4ESC4tYPZtm83NHV5w99j5/kQcFshJvz90FA
	6pQURd92gAoeTiyJwGYFZvV1FY7+sEVMs9ULcCT1PhctaDqSuDAWhzhKeykheSlUMdaNi3z7Jbf
	zmK34ylnJdntEtdxVHkSpOFy+H5xFbcJ6eskby/7/z1CVU7RmDM/mbX1wYBmyx+s+WyGFnanGj1
	5X+LZtv94lqcwWGWcMQE1lPEzC24kdUvPVuP+pLpvz5r9CSFteCxIWM4VCPfCJP6OAmiN4wp0Os
	h3Vx+hh/Q1IGNuGFSj9366wuhC8eF3cBFJ/ugPHz04nNoWLUlhnTACjUizld3MjoZ9XpGknPbyB
	MX0IRXCSJ0ZUJY7EvI9P0do1A8DrqqaZCD7EVqkSC5vyS97D
X-Received: by 2002:a05:6a20:2444:b0:3e2:99ef:ae97 with SMTP id adf61e73a8af0-41c56ca507fmr2156617637.12.1796802361495;
        Tue, 08 Dec 2026 23:46:01 -0800 (PST)
Received: from LMmOS-ACMY47NJV27 ([187.15.103.185])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746fde3bsm948474a12.11.2026.12.08.23.45.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 23:46:01 -0800 (PST)
From: "Hoa X. Nguyen" <nxhoa96@gmail.com>
To: phil@philpotter.co.uk
Cc: jay@artiphishell.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in cdrom_mrw_set_lba_space
Date: Wed,  9 Dec 2026 14:45:56 +0700
Message-ID: <20261209074556.14744-1-nxhoa96@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <axj4o1WQhC4BEyji@equinox>
References: <axj4o1WQhC4BEyji@equinox>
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

On Wed, Dec 09, 2026 at 06:43:47AM +0000, Phillip Potter wrote:
> Thank you for your e-mail. I'd be interested to see your patch for sure.
> I haven't yet passed on the original one for inclusion, but was going to
> do so.

It is at the bottom of this mail, below a scissors line, so "git am
--scissors" will take it straight out of the message. Against 36727e33dc6a
it applies with git am, builds clean at W=1 (x86_64 defconfig, gcc 15.2.0,
drivers/cdrom/ only) and is checkpatch --strict clean apart from the
missing Signed-off-by, which is yours to add and not mine.

Two things to say about it, one that matters and one that does not:

 - the block descriptor length is rejected, same as his. If offset + 3 is
   outside the 16-byte buffer there is no in-bounds byte to store to, so
   refusing is the only thing left. (-EINVAL rather than -EIO; I have no
   real opinion on which.)

 - the mode data length is clamped rather than rejected:

	cgc.buflen = min_t(unsigned int, size, sizeof(buffer));

   Only 16 bytes were ever read in, so sending more than 16 back out is
   never right - but a value larger than 16 is not by itself a malformed
   reply, and that is the part I think is worth five minutes of your time.

> Regarding clamping/the size check, Jay's patch looked fine to me,
> but evidently I need to educate myself more on the meaning of various
> specs :-) In terms of breaking compliant drives, I'd obviously err on
> the side of caution there.

Here is the actual wording, so you can check it rather than take my word.

The point is that MODE DATA LENGTH is the length of the mode data the
drive HAS, not the length it just sent you - and when the allocation
length cuts the transfer short, the drive is specifically forbidden from
shrinking the field to match.

SPC-4, clause "Allocation length":

  "The device server shall terminate transfers to the Data-In Buffer when
   the number of bytes or blocks specified by the allocation length field
   have been transferred or when all available data have been transferred,
   whichever is less. The allocation length is used to limit the maximum
   amount of variable length data (e.g., mode data, log data, diagnostic
   data) returned to an application client. If the information being
   transferred to the Data-In Buffer includes fields containing counts of
   the number of bytes in some or all of the data (e.g., a parameter data
   length field, a page length field, a descriptor length field, an
   available data field), then the contents of these fields shall not be
   altered to reflect the truncation, if any, that results from an
   insufficient allocation length value, unless the standard that
   describes the Data-In Buffer format states otherwise."

Mode data is named there as an example of exactly the variable-length data
the allocation length is limiting.

SCSI-2 (ANSI X3.131-1994), 8.3.3, says the same thing in one sentence, and
it is the one worth remembering:

  "When using the MODE SENSE command, the mode data length field specifies
   the length in bytes of the following data that is available to be
   transferred."

T10 has put the published drafts behind a guest-access form, but the SPC-4
working draft sits on their FTP area without one:

  https://www.t10.org/ftp/spc4r36u-temp.zip

(FrameMaker sources of the book; the allocation-length clause is in
concepts.fm, the mode parameter header in par-mode.fm.)

So a drive that holds more than 16 bytes of mode page data, asked for 16,
answers "here are your 16, I have 1024" - and that is correct behaviour,
not a malformed reply. "size > sizeof(buffer) -> -EIO" turns it into a
failed O_RDWR open of a working MRW drive.

Possibly the quickest check of all is that the kernel already reads the
field this way. sd_read_cache_type() asks with a small buffer on purpose
and uses what comes back to size a second, larger request:

	/* that went OK, now ask for the proper length */
	len = data.length;
	...
	else if (len > SD_BUF_SIZE) {
		sd_first_printk(KERN_NOTICE, sdkp,
				"Truncating mode parameter data from %d to %d bytes\n",
				len, SD_BUF_SIZE);
		len = SD_BUF_SIZE;
	}

A reported length larger than the buffer is the expected case there, and
the response is to truncate with a notice rather than to fail. And
3d676e458fe0, the fix for this same bug class in scsi_cdl_enable(), made
exactly the split this patch makes - clamp the length, reject only the
offsets that cannot be satisfied:

	avail = min_t(size_t, data.length, sizeof(buf));
	if (data.header_length > avail)
		return -EINVAL;

One more thing about the shape of the fix rather than about the spec,
because it bears on what you forward. Bounding only the offset is not
enough, and I measured that rather than assuming it: I built that variant
deliberately and ran it on a kernel without KASAN. With desc_length 14 -
the reply shape Jay's reproducer uses - the guard fires, "cdrom: failed
setting lba address space", open fails EROFS, and no MODE SELECT is issued
at all, so the published reproducer passes. With desc_length 0 the store
is in bounds, the guard never fires, and the guest still dies:

  cdrom: sr0: mrw address space DMA selected
  Kernel panic - not syncing: stack-protector: Kernel stack is corrupted
  in: cdrom_mrw_set_lba_space.constprop.0+0x139/0x140

because cgc.buflen = size is what sizes both the MODE SELECT and the
residual memset at the end of scsi_execute_cmd(). Both patches in flight
do bound the length, Jay's included, so this is not a criticism of his -
it is only a reason not to drop the size half if the compliance concern
makes it look optional. Clamp it, don't remove it.

> Can I ask about your methodology out of interest, and how you found/noticed this?

Nothing exotic. It started from 3d676e458fe0 ("scsi: core: Validate MODE
SENSE lengths in scsi_cdl_enable()"). That is a device-supplied MODE SENSE
length used against a fixed stack buffer, and the obvious question was
whether the same pattern sits at the other call sites. So I went through
the callers of scsi_mode_sense() and cdrom_mode_sense() looking for a
length that comes out of the reply and is then used without being checked
against the buffer it indexes or sizes. cdrom_mrw_set_lba_space() has both
of them in four lines, which is how it came up. (I had not seen your
thread at that point - Jay reported it first, and that is the record.)

The checking is done with an emulated device rather than hardware. A
usbredir peer written in Python - no binaries, no firmware - presents a USB
CD-ROM to a QEMU guest, so every reply the drive makes is chosen by the
script: INQUIRY, GET CONFIGURATION, MODE SENSE, including replies no real
drive would ever send. The guest runs a KASAN kernel and a single static
init that opens /dev/sr0 O_RDWR once and powers off, so a bad access is
reported with its frame layout rather than guessed at from a crash. The
same rig runs the conforming reply as a control on the patched kernel:
that arm selects the address space and the open succeeds.

The honest limit of that is worth stating, since it is the half you care
about. It is an emulated conforming reply, not a conforming drive. I have
no MRW hardware, so "the clamp does not break a working drive" rests on a
reply I wrote to be conforming plus the spec wording above, and not on a
real one. If anyone on the list has an MRW-capable drive, a single O_RDWR
open of it on a patched kernel would be worth more than everything I
measured.

The reproducer is yours if you want it, and Jay's: about 600 lines of
Python, an 80-line C init, two config fragments and four shell scripts.
No binaries, no disk images, no firmware blobs. It needs
qemu-system-x86_64 with usbredir and a kernel tree to build against, and
it is parameterised on both length fields, so the conforming reply, the
over-long one and the malformed one all run against the same kernel.
I would rather send it off-list than post a bug-finding harness to lkml,
but it is small and there is nothing in it you could not write yourself in
an afternoon.

(My earlier message in this thread went out under a different display
name, same address - sorry for the confusion.)

Regards,
Hoa X. Nguyen

-- >8 --
Subject: cdrom: Validate MODE SENSE lengths in cdrom_mrw_set_lba_space()

cdrom_mrw_set_lba_space() uses length fields returned by MODE SENSE to
place a byte in a 16-byte stack buffer and to size the MODE SELECT that
follows. A device can report a block descriptor length and a mode data
length that are both larger than that buffer, and neither is checked
against it.

The store then writes a device-selected byte up to 64KB past the end of
the buffer. cdrom_mode_select() can send up to 65537 bytes starting at
the buffer, disclosing stack contents to the device, and the same
cgc.buflen reaches scsi_execute_cmd() as bufflen, so a residual reported
on that command zeroes stack past the buffer as well.

This is reachable from cdrom_open() -> cdrom_open_write() ->
cdrom_mrw_open_write() for any device that advertises MRW write support
and is opened for writing. On a desktop host a removable-media
automounter supplies that write-open, so no userspace access to the
block device by the attacker is required.

On upstream commit fe6ff8d5d675 ("Linux 7.4-rc5"), a build-specific
QEMU/USB-gadget proof executed an attacker-chosen command as uid 0 and
created a UID-0-owned marker, with KASLR, SMEP, SMAP, the stack
protector and IBT enabled. The same chain was repeated against a
distribution kernel on physical hardware.

Reject a block descriptor length that leaves no in-bounds byte to store
to, and clamp the MODE SELECT length to the buffer. The mode data length
reports what the device has available rather than what it transferred,
so a conforming drive may report more than the 16 bytes that were asked
for; clamping keeps those drives working while bounding what is sent.

The issue was reported first by Jay Vadayath, and was independently
found during security research at OPSWAT Unit 515, in an audit of the
device-supplied MODE SENSE length fields reachable from cdrom_open().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Jay Vadayath <jay@artiphishell.com>
Closes: https://lore.kernel.org/linux-kernel/20261111224541.56371-1-jay@artiphishell.com/
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Hoa X. Nguyen <nxhoa96@gmail.com>
---
 drivers/cdrom/cdrom.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/cdrom/cdrom.c b/drivers/cdrom/cdrom.c
index c717e35ea2af..317816e6eed4 100644
--- a/drivers/cdrom/cdrom.c
+++ b/drivers/cdrom/cdrom.c
@@ -555,7 +555,8 @@ static int cdrom_mrw_set_lba_space(struct cdrom_device_info *cdi, int space)
 	struct packet_command cgc;
 	struct mode_page_header *mph;
 	char buffer[16];
-	int ret, offset, size;
+	unsigned int offset, size;
+	int ret;
 
 	init_cdrom_command(&cgc, buffer, sizeof(buffer), CGC_DATA_READ);
 
@@ -570,8 +571,14 @@ static int cdrom_mrw_set_lba_space(struct cdrom_device_info *cdi, int space)
 	offset = be16_to_cpu(mph->desc_length);
 	size = be16_to_cpu(mph->mode_data_length) + 2;
 
+	/* the device picks the offset, so it has to land in the buffer */
+	if (offset + 3 >= sizeof(buffer))
+		return -EINVAL;
+
 	buffer[offset + 3] = space;
-	cgc.buflen = size;
+
+	/* MODE SENSE reports what is available, we only read this much */
+	cgc.buflen = min_t(unsigned int, size, sizeof(buffer));
 
 	ret = cdrom_mode_select(cdi, &cgc);
 	if (ret)
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.54.0

